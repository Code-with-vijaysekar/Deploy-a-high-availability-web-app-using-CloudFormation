
# Delete udagram stack first
aws cloudformation delete-stack --stack-name udagram
aws cloudformation wait stack-delete-complete --stack-name udagram

# Delete network stack
aws cloudformation delete-stack --stack-name network
aws cloudformation wait stack-delete-complete --stack-name network

