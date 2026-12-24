FROM python:3.12-slim
WORKDIR /app
COPY tarif.py .
USER 1000
CMD ["python", "-c", "import tarif; print(tarif.frais_livraison(50))"]
