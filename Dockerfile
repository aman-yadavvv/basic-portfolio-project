# base image

FROM python:3-alpine

WORKDIR /app
#code

COPY . .

RUN pip install Django

EXPOSE 8000

CMD ["python","manage.py","runserver", "0.0.0.0:8000"]
