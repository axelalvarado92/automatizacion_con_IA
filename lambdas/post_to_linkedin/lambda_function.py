def handler(event, context):

    title = event.get("title")
    summary = event.get("summary")

    linkedin_post = f"""
🚀 New article published!

{title}

{summary}

#AI #Cloud #Serverless
"""

    event["linkedin_post"] = linkedin_post

    return event