FROM python:3.13-slim

WORKDIR /app

COPY ./requirements.txt /tmp/
RUN pip install -r /tmp/requirements.txt

COPY ./app.py /app/
COPY ./config.toml /app/.streamlit/config.toml
COPY ./secrets.toml /app/.streamlit/secrets.toml

ENTRYPOINT ["python3"]
CMD ["-m", "streamlit", "run", "./app.py"]
