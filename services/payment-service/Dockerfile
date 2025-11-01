FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py ./
ENV USER=1000
USER 1000
EXPOSE 8081
CMD ["python", "app.py"]
