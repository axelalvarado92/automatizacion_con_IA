import json
import os
import requests

def handler(event, context):
    print("EVENT:", event)

    # por si viene como lista
    if isinstance(event, list):
        event = event[0]

    api_key = os.environ["OPENAI_API_KEY"]

    title = event.get("title", "")
    content = event.get("content", "")

    prompt = f"""
Summarize this article in a professional way:

Title: {title}
Content: {content}
"""

    response = requests.post(
        "https://api.openai.com/v1/chat/completions",
        headers={
            "Authorization": f"Bearer {api_key}",
            "Content-Type": "application/json"
        },
        json={
            "model": "gpt-4.1-mini",
            "messages": [
                {"role": "user", "content": prompt}
            ]
        }
    )

    data = response.json()
    print("OPENAI RESPONSE:", data)

    summary = data["choices"][0]["message"]["content"]

    return {
        "articleId": event.get("articleId"),
        "title": title,
        "content": content,
        "summary": summary
    }