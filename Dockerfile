FROM python:3.13
EXPOSE 8080
WORKDIR /api
COPY requirements.txt .
RUN pip3 install -r requirements.txt
COPY . .
CMD ["gunicorn", "--workers", "2", "--bind","0.0.0.0:8080", "app:app"]
