def handler(event, context):
    print("EVENT:", event)

    title = event.get("title") or ""
    summary = event.get("summary") or ""

    print("TITLE:", title)
    print("SUMMARY:", summary)

    x_post = f"{title} - {summary[:120]} #AI #Cloud"

    return {
        "post": x_post
    }