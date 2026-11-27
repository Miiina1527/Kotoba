# ML Kit discovers component registrars from manifest metadata via reflection.
-keep class * implements com.google.firebase.components.ComponentRegistrar {
    public <init>();
}
