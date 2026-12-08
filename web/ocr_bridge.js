(() => {
  const languages = {
    ja: 'jpn', es: 'spa', en: 'eng', zh: 'chi_sim', ko: 'kor',
    pt: 'por', fr: 'fra', de: 'deu', it: 'ita', ru: 'rus',
    ar: 'ara', th: 'tha', vi: 'vie', hi: 'hin',
  };
  const workers = new Map();
  let nextId = 0;
  const modelFor = (language) => {
    const parts = language.trim().toLowerCase().replace(/_/g, '-').split('-');
    if (parts[0] === 'zh' && parts.some((part) =>
      ['hant', 'tw', 'hk', 'mo'].includes(part))) return undefined;
    return Object.prototype.hasOwnProperty.call(languages, parts[0])
      ? languages[parts[0]] : undefined;
  };
  window.kotobaOcrSupports = (language) => Boolean(modelFor(language));

  window.kotobaOcrStart = async (language) => {
    const model = modelFor(language);
    if (!model) throw new Error(`OCR web no disponible para el idioma: ${language}`);
    if (!window.Tesseract) throw new Error('No se pudo cargar el motor OCR local.');
    const base = new URL('ocr/', document.baseURI).href;
    const worker = await window.Tesseract.createWorker(model, 1, {
      workerPath: `${base}worker.min.js`,
      corePath: `${base}core`,
      langPath: `${base}lang`,
      gzip: false,
      workerBlobURL: false,
      cachePath: 'kotoba-ocr-tessdata-fast-87416418',
    });
    const id = String(++nextId);
    workers.set(id, worker);
    return id;
  };

  window.kotobaOcrRecognize = async (id, bytes) => {
    const worker = workers.get(id);
    if (!worker) throw new Error('El motor OCR no está inicializado.');
    const result = await worker.recognize(new Blob([bytes]), {}, { blocks: true });
    const lines = [];
    for (const block of result.data.blocks || []) {
      for (const paragraph of block.paragraphs || []) {
        for (const line of paragraph.lines || []) {
          const text = line.text.trim();
          const box = line.bbox;
          if (text && box && box.x1 > box.x0 && box.y1 > box.y0) {
            lines.push({ text, x: box.x0, y: box.y0,
              width: box.x1 - box.x0, height: box.y1 - box.y0 });
          }
        }
      }
    }
    return JSON.stringify(lines);
  };

  window.kotobaOcrClose = async (id) => {
    const worker = workers.get(id);
    if (!worker) return;
    workers.delete(id);
    await worker.terminate();
  };
})();
