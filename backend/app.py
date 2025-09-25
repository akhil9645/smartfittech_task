from flask import Flask, request, jsonify
from flask_cors import CORS
import mediapipe as mp
import numpy as np
import cv2
from PIL import Image
import io
import base64

app = Flask(__name__)
CORS(app)

mp_pose = mp.solutions.pose


def landmark_to_dict(landmark, image_w=None, image_h=None):
    # landmark has x,y,z and visibility (0..1) where x,y normalized (0..1)
    d = {
        'x': float(landmark.x),
        'y': float(landmark.y),
        'z': float(landmark.z),
    }
    # If we have image size, also provide pixel values
    if image_w and image_h:
        d['px'] = float(landmark.x * image_w)
        d['py'] = float(landmark.y * image_h)
    return d


@app.route("/health", methods=["GET"])
def health():
    return jsonify({"status": "ok", "service": "mediapipe-backend"})


@app.route("/process_image", methods=["POST"])
def process_image():
    image = None
    try:
        if 'file' in request.files:
            f = request.files['file']
            image = Image.open(f.stream).convert('RGB')
        else:
            data = request.get_json(force=True, silent=True) or {}
            b64 = data.get('image_base64')
            if not b64:
                return jsonify({'error': 'No image provided'}), 400

            # remove data URL prefix if present
            if b64.startswith('data:'):
                b64 = b64.split(',')[1]
            img_bytes = base64.b64decode(b64)
            image = Image.open(io.BytesIO(img_bytes)).convert('RGB')
    except Exception as e:
        return jsonify({'error': f'Invalid image: {str(e)}'}), 400

    # Convert to numpy array
    img_np = np.array(image)
    h, w, _ = img_np.shape

    # Run MediaPipe Pose
    with mp_pose.Pose(static_image_mode=True, min_detection_confidence=0.5) as pose:
        results = pose.process(img_np)
        if not results.pose_landmarks:
            return jsonify({'status': 'no_pose', 'keypoints': []}), 200

        landmarks = results.pose_landmarks.landmark
        keypoints = []
        for idx, lm in enumerate(landmarks):
            # mp returns 33 landmarks for pose
            d = {
                'index': idx,
                'x': float(lm.x),
                'y': float(lm.y),
                'z': float(lm.z),
                'visibility': float(lm.visibility) if hasattr(lm, 'visibility') else None,
                'px': float(lm.x * w),
                'py': float(lm.y * h)
            }
            keypoints.append(d)

    return jsonify({
        'status': 'ok',
        'keypoints': keypoints,
        'meta': {'width': w, 'height': h}
    })


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
