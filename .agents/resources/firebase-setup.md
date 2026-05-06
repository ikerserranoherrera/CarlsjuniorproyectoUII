# 📚 Configuración Firebase - Carl's Jr.

1. **CLI**: Ejecutar `flutterfire configure`.
2. **Colecciones**: Crear la tabla `productos` con los campos definidos en el modelo.
3. **Seguridad**:
   ```javascript
   allow read, write: if request.auth != null;
   ```
