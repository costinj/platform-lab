from fastapi import FastAPI
from pydantic import BaseModel
from typing import Dict

app = FastAPI(
    title="DevOps Practice FastAPI",
    description="A simple FastAPI app for demo purposes",
    version="1.0.0"
)

class User(BaseModel):
    name: str

@app.get("/health")
def health() -> str:
    return "OK"

@app.post("/users")
def create_user(user: User) -> Dict[str, str]:
    return {"message": f"User {user.name} created"}
