FROM python:3.12-slim

WORKDIR /app

COPY app.py logic.py ./
COPY web ./web
COPY tests ./tests
COPY index.html ./index.html

ENV HOST=0.0.0.0

EXPOSE 8765

HEALTHCHECK --interval=15s --timeout=5s --retries=3 --start-period=5s   CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8765/', timeout=3)"

CMD ["python", "app.py"]
