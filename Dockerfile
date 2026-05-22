# Imagen base oficial de Grafana
FROM grafana/grafana:latest

# Metadatos LABEL
LABEL maintainer="Francisco Flefil" \
      version="1.0.0" \
      description="Imagen de Grafana para clínica privada - EA2"

# Declarar el VOLUME para persistir los datos de Grafana
VOLUME ["/var/lib/grafana"]

# Puerto de la interfaz web de Grafana
EXPOSE 3000
