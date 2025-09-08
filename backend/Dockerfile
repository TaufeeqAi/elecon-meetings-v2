FROM python:3.9-slim-buster

WORKDIR /app

COPY ./requirements/base.txt .

RUN pip install --no-cache-dir -r base.txt

COPY . .

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]
