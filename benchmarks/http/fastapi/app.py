# FastAPI under uvicorn, one worker per core: decision 0008's routes.
# Needs `pip install -r requirements.txt` first (a virtual environment is best).
#   uvicorn app:app --host 127.0.0.1 --port 18084 --workers <cores> --no-access-log
from fastapi import FastAPI
from fastapi.responses import PlainTextResponse

app = FastAPI()


@app.get("/plaintext", response_class=PlainTextResponse)
def plaintext() -> str:
    return "Hello, World!"


@app.get("/json")
def json_route() -> dict:
    return {"message": "Hello, World!"}
