def handler(event, context):
    print("EVENT:", event)

    results = event.get("results", [])

    merged = {}
    for item in results:
        merged.update(item)

    subject = f"Article processed: {event.get('title')}"

    return {
        "subject": subject,
        "posts": merged
    }