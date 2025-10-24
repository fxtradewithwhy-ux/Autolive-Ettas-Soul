#!/usr/bin/env bash
# Simple deploy script for Google Cloud Run
# Edit PROJECT_ID, REGION, SERVICE_NAME as needed, then run: bash deploy.sh

PROJECT_ID="${PROJECT_ID:-your-gcp-project}"
REGION="${REGION:-us-central1}"
SERVICE_NAME="${SERVICE_NAME:-autolive-suite}"
IMAGE="gcr.io/$PROJECT_ID/$SERVICE_NAME:latest"

echo "Building Docker image..."
gcloud builds submit --tag "$IMAGE" || { echo 'gcloud builds submit failed'; exit 1; }

echo "Deploying to Cloud Run..."
gcloud run deploy "$SERVICE_NAME" --image "$IMAGE" --region "$REGION" --platform managed   --allow-unauthenticated --set-env-vars-file=.env || { echo 'gcloud run deploy failed'; exit 1; }

echo "Deployed. Run: gcloud run services describe $SERVICE_NAME --region $REGION --platform managed"
