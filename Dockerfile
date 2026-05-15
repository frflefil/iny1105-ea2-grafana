# Imagen base oficial de Grafana
FROM grafana/grafana:latest

# TODO: Agrega los metadatos LABEL
#       Campos requeridos: maintainer, version, description
#       Ejemplo: LABEL maintainer="tu-correo@example.com"

# TODO: Declara el VOLUME para persistir los datos de Grafana
#       Directorio de datos de la aplicación: /var/lib/grafana
#       Directorio de logs del servicio:      /var/log/grafana

# Puerto de la interfaz web de Grafana
EXPOSE 3000

# El CMD ya está definido en la imagen base — no es necesario redefinirlo
