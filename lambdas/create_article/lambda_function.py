import json
import os
import uuid
import boto3

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(os.environ["TABLE_NAME"])


def handler(event, context):

    body = json.loads(event["body"])

    article_id = str(uuid.uuid4())

    item = {
        "ArticleId": article_id,
        "title": body.get("title"),
        "content": body.get("content")
    }

    table.put_item(Item=item)

    return {
        "statusCode": 200,
        "body": json.dumps({
            "message": "Article created",
            "articleId": article_id
        })
    }