def lambda_handler(event, context):
    print("Hello! Lambda triggered by EventBridge")
    return "Lambda executed successfully!"