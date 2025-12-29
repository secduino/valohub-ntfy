# ValoHub Ntfy Server Configuration
# Render Web Service olarak çalışır
#
# Docker Image: binwiederhier/ntfy
# Render'da Custom Docker Image olarak deploy edilir

# ============================================
# Dockerfile
# ============================================
FROM binwiederhier/ntfy:latest

# Config dosyasını kopyala
COPY server.yml /etc/ntfy/server.yml

# Port
EXPOSE 80

# Başlat
CMD ["serve", "--config", "/etc/ntfy/server.yml"]
