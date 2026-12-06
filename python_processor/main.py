
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel

app = FastAPI(title="Automation Task Processor")


class TaskRequest(BaseModel):
    id: int
    user: str
    task: str
    priority: str


@app.get("/")
def home():
    return {
        "message": "Python Task Processor is running"
    }


@app.post("/process")
def process_task(request: TaskRequest):

    try:
        task = request.task.strip()

        if not task:
            raise HTTPException(
                status_code=400,
                detail="Task cannot be empty"
            )

        # Initial processing test
        result = (
            f"Python successfully received request "
            f"#{request.id}: {task}"
        )

        return {
            "success": True,
            "request_id": request.id,
            "user": request.user,
            "priority": request.priority,
            "status": "completed",
            "result": result
        }

    except HTTPException:
        raise

    except Exception as error:
        raise HTTPException(
            status_code=500,
            detail=str(error)
        )
