# QueueCare Clinic Queue

A local clinic queue demonstration built with Flask, SQLite, QR codes and Prometheus metrics. A visitor books a token; the doctor dashboard calls the next person and displays the queue.

[Try the browser edition](https://lakshaywalia.com/demos/browser/?project=queuecare-clinic-queue) · [Portfolio](https://lakshaywalia.com/projects.html)

## Run locally

```bash
docker build -t queuecare .
docker run --rm -p 127.0.0.1:5000:5000 -e CLINIC_PUBLIC_URL=http://127.0.0.1:5000/patient queuecare
```

Open `/patient` for token booking and `/doctor` for the doctor dashboard. `/metrics` exposes application counters. The container creates its own fresh SQLite database.

For Python execution, install `requirements.txt` and run `python clinic_offline.py`. `CLINIC_DATABASE` can select a local database path.

## Demo scope and privacy

Use fictional names only. The doctor controls have no authentication; this is a local demonstration, not a production patient-management deployment. The public browser edition is a separate client-side simulation.

No original clinic database, patient records, generated QR code or private backup is included in any published branch history. Kubernetes, Terraform and Jenkins files are supplied examples; a running cloud deployment is not claimed.

## Verified local demonstration

A fresh Docker build booked two fictional visitors. Calling the next person advanced the serving token from 0 to 1, and Prometheus counters were available. The screenshot contains demonstration names only.

![QueueCare doctor dashboard with fictional demo records](docs/doctor-demo.jpg)
