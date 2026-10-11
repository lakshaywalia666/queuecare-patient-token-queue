FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY clinic_offline.py .
ENV CLINIC_DATABASE=/data/queuecare.db
EXPOSE 5000
CMD ["python","clinic_offline.py"]
