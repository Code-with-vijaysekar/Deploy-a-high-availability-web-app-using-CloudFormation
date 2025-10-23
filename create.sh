# Create network stack first
aws cloudformation deploy \
    --template-file udagram.yaml \
    --stack-name udagram \
    --capabilities CAPABILITY_NAMED_IAM

# Create Udagram stack using network outputs
aws cloudformation deploy \
    --template-file network.yaml \
    --stack-name network \
    --capabilities CAPABILITY_NAMED_IAM \
    --parameter-overrides EnvironmentName=Udacity
