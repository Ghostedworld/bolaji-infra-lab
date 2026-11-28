from fastapi import FastAPI
from datetime import datetime
import redis
import os


app = FastAPI()

r = redis.Redis(host="redis", port=6379, password=os.getenv("REDIS_PASSWORD"), decode_responses=True)

os.makedirs("logs", exist_ok=True)

@app.get("/")
def read_root():
	timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
	
	with open("logs/visitor.log", "a") as file:
		file.write(f"Request recieved at: {timestamp}\n")
	
	count = r.incr("hits")
	return {"status": "success", "visits": count}
