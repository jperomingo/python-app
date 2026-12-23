FROM python:3.16.0a3-alpine3.24

COPY ./requirements.txt /tmp

RUN pip install --no-cache-dir -r /tmp/requirements.txt

COPY --chmod=755 ./src /app

CMD [ "python", "/app/docker-app-complex.py" ]