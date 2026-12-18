This is a project dedicated to get me familiar with using linux, bash, git, and python, basically the starting point in my DevOps journey!

Day 1: 
I created the folder.
I used echo to print date, disk usage and memory, froma file. I also had to use chmod to allow user(me) to be able to execute the file.
Used tools: chmod,echo, df -h, free -h, date, mkdir, vim filename(to write the code).

Day 2: 
Now i have to make sure that everytime i run the code, a file gets saved into a folder called logs(and the folder gets created if it does'nt exist yet). The file name must be report_date that the code gets runned. So i used Cat to forward the returned result of day 1 into the report file. Basically the report file will have the name of the infra, date, disk usage and memory, and it gets saved into the logs folder.
used tools: mkdir, cat(>>), date +%F(gets the current full date), touch, cd ../(my code didnt work until i added this to the report_file because the log folder was on folder above, and i was calling the code from the scripts folder).

Day 3:
Committing to Github and also updating the Readme.md file. I have to commit through ssh only.
Used tools: git branh -M main, git remote add, git push.

Day 4:
Added a line of code to count the number of report files in the log folder and print it out. I also untracked the log file, and other "sensitive" files from git.
Tools: ls, |, wc -l, git rm --cached -r(for folder), git rm --cached(for file).

Day 5:
Today was pretty hard, had to use tools i doubt i'll be able to remember without searching the web, but i succeeded in using python to search my log file, read the most recent file and print its last three line if it exists.
Tools: os, glob, open(), readlines()[]

Day 6:
I guess it gets harder everyday, cos today really drained. I was to convert every pathway in my morning_report.sh file to absolute paths so that the paths are called correctly no matter where i run the script, and also call the log_reader.py file at the bottom of my morning_report file. It worked but then another issue popped out, the log_reader.py file has rlative paths in it so its not getting called if i run my script outside of the scripts folder, so i had to find a way to get the file current directory, so i can cd to the mother directory, but python doesnt work like bash, had to dig deep. I found the Path() module, so i tried using Path().cwd() but it only gets the diretory where the scripts is being run, i later found the Path(__file__).parent which finally solved my problem.
Tools: BASH_SOURCE[0], pathlib, Path, Path(__file__).parent.

Day 7:
I'm supposed to make my scripts work in a way that if i delete my logs folder, or don't have one, a new folder gets created by itself without any error but turns out i've already achieved that with the way i structured my scripts, so i spent today deleting my scripts and rewriting if from scratct without any help. Basically going over everything i learnt this week.

Day 8:
I used grep to search for error words in the syslog file, then pipe head to it to get the top 5 results, and the put it in the morning_report.sh file. After confirming it works, i used tail -n 10 for the report file generated to confirm it pops up in the file.
Tools: grep, head -n, tail -n, | (moving on forward i wont be referencing tools ive used before on a new day)

Day 9:
I had to reformat the df -h command to return just the c drive / usage percentage. Initailly i used sed to get from the second line up to the total amount of lines there, and the pipe awk to get the percentage column it worked but turns out i dont need sed for that, i could just / to the df command and then pipe tail to it and then pipe awk to it.
Tools: df -h /, awk, awk '{print $5}', sed(even though i had to remove it, i used it and learnt something from it)

Day 10:
I used while loop to echo heartbeat every 5 seconds, then usd '&' to allow background task while it goes on, then used ps aux | grep inifinite to get its pid, ran kill pid to kill its process, and then ps aux | grep inifinite to finally confirm its dead.
Tools: while true do, sleep, ps, aux, kill, &.

Day 11:
I learnt how to use crontab to automate my morning_report.sh file, i made it run every 2 minutes. But there were some issues, like some stuff werent showing so i had to create a file to direct the logs and errors so i could see what went wrong. Turns out because the new file, which i name morning_report.log, is in my log folder, and its now my most recent file everytime the crontab runs, its what the log_reader.py file gets instead of  my most recent report_file, so i had to edit the py file to narrow down the seacrh. after confirming everythiing works, i then changed the crontab to run every 8am. I also had to deal with the syslog having no error, so i just have the system error header having nothing below it with made it look like something broke or isnt working, so i had to remove its head -n 5 piped to it and include -m to my grep, grep -m 5 -i, and then add || echo "No errors found!" >> $REPORT_FILE.
Tools: crontab -l, crontab -e, > 2>&1, ||, grep -m

Day 12:
Today was about using "find" to find files older than 5 days, and then delete it/them. Kinda fast cos i already have exprience using find. I also used touch -d to create a file and set custom timestamp "5 days ago"
Tools: find, -iname, -mtime, -exec, touch -d

Day 13:
Today was about using lograte, seems kinda complicated. Took lots of googling, and asking ai how it works.Basically yo create a file using sudo vim /etc/logrotate.d/appname and then give it what to do. You must first point out the directory you want the automation to run in, it uses absolute path. And then tell it what to do {daily (runs everyday), rotate(the counter, and according to my current understanding, might be wrong or right, this is like a loop, goes through the numbers od files, and deletes if its more than it to maintain), compress(compresses the file according to the counter, if rotate is 30, compress the oldest file after more than 30 files), maxage(max amount of days before deleting, if maxage is 30, it deletes files older than 30 days). you can dry run it using sudo logrotate -d /etc/logrotate.d/appname and it confirms if it works.
Tools: logrotate{daily, rotate, maxage}
edit: just found out compress doesnt do that, its imediate compress. so i have to switch to weekly instead of daily so it compresses every week.

Day 14:
So I rearranged the schedule to leave sundays open for reviews and maybe working on completed days, but i wasnt really able to do anything that day.

Day 15:
I was ahead of schedule after the rearrangement, so i did the review I was supposed to do on sunday today.

Day 16:
I created a vault.txt file, and confirmed the file ownership is root:root, and then used single command privilege elevation to append a text to the vault file using tee -a. I then created a new user using adduser, add them to the sudo group using sudo usermod -aG sudo name, and then swicth to the new user using su - name. I then confirmed the user has access to the root using sudo ls -l /root.
Tools: sudo, chown, su -, usermod -aG, adduser, tee -a.

Day 17:
Took to days away due to busy schedule and also working on a python lab, which by the way is way harder than this roadmap. Today i worked on querrying a public RESTAPI directly from my terminal using curl -s, and then using jq -r '.[]' o clean it up.
Tools: curl -s, jq -r '.[]'.

Day 18:
I worked with Dig +short, nslookup, traceroute to lookup google.com ip4 address and also get a list of sequential gateway loops.
Tools: dig +short, nslookup, traceroute.

Day 19:
I worked with python3 -m http.server 8080 to create a local server, and then i used ss tulpn | grep 8080 and lsof -i/i:8080 to find the pid of the active port :8080 being ran before killing it with kill pid. On a side note, i also used ps aux | grep 8080 to do the same thing but the recommended is ss -tulpn | grep 8080.
Tools: python3 -m http.server, ss -tupln, lsof -i:8080.

Day 20:
Python is hard ngl. So i had to use urllib.response to perform a HTTP request, then parse the json body using json.loads() and then write it to a file in the log directory called metric.txt. I also had to handle error using urllib.error nd try-except block. Hard.
Tools: urllib.response, urllib.error, try, except, json.load, open("", "w").

Day 21:
Free day so i did review from day 1 to 16, trying to do it from memory on a new user account. Stopped at 16 cos my battery died.

Day 22:
Worked on setting SSH client config file. Host is called my lab, and running ssh mylab initiates an SSH handshake, Hostname github.com and User is git. The IdentityFIle is directed to the ssh id file, and i used yes for the IdentitiesOnly.
Tools: ssh, Host, Hostname, User, IdentityFile, IdentitiesOnly.

Day 23:
I worked in writing a client side git pre-commit hook that scans staged/committed files for a certain string that i cant add here cos else this file wont get staged. It was hard ngl, struggled with the bash if statement there, so i later had to get help from AI, but i can do it on my own from now on.
Tools: git hooks, git diff --cached, grep -iE (case insensitive search), grep '^\+'(Looks for newly added lines).

Day 24:
I created a new branch, switched to it, edited a file there and committed the file. Then i switched back to my main, edited same file with something diferent and then committed it too. After everything, then i merged, which failed, so i had to open the filel to check the markers for which to leave or delete. and then "git add README.md", "git merge --continue" and finally pushed.
Tools: git branch, git switch , git switch -c name, git checkout, git merge, git merge --continue.

Day 25:
This the hardest i've done with bash, worked on almost everything i've used and new tools. On a fresh machine i'm to clone the infra lab repo into it and make it everythig works as it should, but due to the way i've structured my paths right from the beginning, everything worked smoothly without me breaking a sweat, except for the logrotate and systemd service files. That means i need to create a template that can get pushed to github and a setup .sh file that loads everything and sends them to the right directories when runned. Since the three template files(morning_report.service which is for systemd, morning_report.timer which is also for systemd and bolaji-infra-lab which is for logrotate) uses absolute paths, i have to make the setup file able to find the spot where the paths are to be and replace it with the correct absolute path and user name of the machine using sed. Then I madee the setup file copy them into the systemd and logrotate folders respectively and activated daemon-reload and systemctl enable --now at the bottom of the file.

Tools: sed -i 's|||g' filename, git clone, cp, systemctl enable --now filename.timer.

Day 26:
I worked on using tmux today. Getting familiar with starting sessions and detaching them,  and the re attaching them. Also window splitting so i can do multiple stuff at the same time, either horizontally or vertically.
Tools: tmux, tmux new -s name, tmux ls, ctrl C + B, ctrl C + D, ctrl C + ", tmux attach -t name.

Day 27:
Today is about learning about the usage of apt, dpkg, make and gcc. "apt install" downloads and install packages from online while also resolving any sort of missing or uncompleted external dependency issues. "dpkg" install .deb files offline but fails if there are missing external dependencies the file needs. "make" calls to "gcc", which is a C/C++ compiler, to build its executable binaries that can be executed in the folder. "Make install" makes the created c/c++ excutable binaries accessible from any where, not just the folder. And lastly, "./configure" checks if the system meets up with the requirements needed, and if so it generates a "Makefile".
Tools: apt, dpkg, make, make install, gcc, ./configure.

Day 28:
I did the phase 1 exam and passed most of it on my own, i'm planning on redoing it again any time soon on my own for everything this time, but i'm good enough to go for phase 2!

Phase2:
Here I learn about using Docker AWS and Terraform.

Day 29:
Today i installed Docker, created a basic python fastapi that returns success if done correctly, wrote my first docker code(still need more practice) and then built a docker image of it and ran it.
Tools: Docker, FastAPI, docker build -t . docker run -p, FROM, WORKDIR, COPY, RUN, CMD, requirements.txt, DockerFile.

Day 30:
Today i had to work with reducing the docker image file, by using the multi-stage docker build(AS builder) to reduce the image size to 143mb from 250mb.
Tools: AS Builder, ENV, Alpine linux base.

Day 31:
I took some few days away after finishing day 31 due to some personal issues so i wasnt able to log it until now. I updated my api to create a visitr log file inside my container, and then i had to mount a docker volume to make sure the data inside my container(The visitor log) stays even if my container gets deleted.
Tools: docker volume create, docker rm -rf container name, docker run -d -p -v volume_name:/app/logs --name containe_rname image_name, docker ps, docker volume ls, docker exec container_name linux_command docker_folder.

Day 32:
Today I spinned up a second container running a Redis database and then creating a custom Docker network so the api container can talk to the database container using its container name as the host URL.
Tools: Redis, docker network create, docker network ls, docker -d --name container_name --network network_name redis:alpine, docker -d -p --name --network network_name image_name.

Day 33:
Today I worked with creating a docker compose.yaml file to automatically doing what I was doing on day 32, it handled the creation of the docker image, the network create, the redis:alpine image and the api container and maps the host port to the container port as it was written in the compose file. Then i ran docker compose up -d --build, and after i confirmed everything was working well i ran docker compose down.
Tools: docker compose up -d --build, services, web, build, port, depends_on, redis image, docker compose down.

Day 34:
I worked on securing my redis database by creating a .env file and putting a  password there to lock it so that only the container with access to the password can manipulate the database, and keeping the file out of github.
Tools: .env, environment.

Day 35:
Free day so i used it to go away what i learnt over the week.

Day 36:
Today I worked with tagging my image and pushing it to a public container registry so it can be downloaded from anywhere for use.
Tools: Docker push, docker login, docker build -t username/projectname:v1.

Day 37:
I created an aws console account and then configured it, creating a IAM user after that and then connecting it to my wss/cli to run terraform. I will admit i didn't understand the code I was copying into my main.tf file, but i'll get there soon. After creating the main.tf file, i then ran terraform init, terraform validate, terrafrom plan and then terraform apply. After confirming everything is working as it should, then i used terraform destroy.
Tools: terraform init, terraform validate, terraform plan, terraform apply, terraform destroy, aws configure.

Day 38:
Today is about migrating the terraform.tfstate file so that its stored to inside the s3 bucket created using the "backend s3".
Tools: backend s3, bucket, key, region, encrypt, use_lockfile, terraform init -migrate-state, aws s3 ls, aws s3 ls s3://bucketname, terraform state list.

Day 39:
Provisioned a custom AWS VPC, public subnet (`10.0.1.0/24`), internet gateway, and public route table (`0.0.0.0/0`) using Terraform, backed by the S3 remote state bucket. Learned how Terraform resource references (`aws_vpc.main.id`, `aws_internet_gateway.igw.id`) establish implicit dependencies and pass live AWS resource IDs between blocks.
Struggled with: Wrapping resource references in quotes (`"aws_vpc.main.id"`), which caused AWS to reject the literal string with `InvalidVpcId.Malformed` until I removed the quotes and re-ran `terraform apply`.
Tools: aws_vpc, aws_subnet, aws_internet_gateway, aws_route_table, aws_route_table_assciation.

### Day 40 — The Engine (EC2)
- **Date:** 2026-12-11
- **Environment:** AWS (`us-east-1`), WSL, `tmux`, `vim`, Git (`bolaji-infra-lab`)
- **What Was Built & Verified:**
  - Configured `aws_security_group` (`web_sg`) in `aws_vpc.main.id` with standalone `aws_vpc_security_group_ingress_rule` and `aws_vpc_security_group_egress_rule` resources (including SSH port 22 and HTTP port 80).
  - Looked up Ubuntu 24.04 Noble AMI dynamically via `data "aws_ami" "ubuntu"` (owner `099720109477`).
  - Launched `aws_instance.web_server` (`t3.micro`) into `aws_subnet.public.id` with `key_name = "bolaji-ec2"` and `associate_public_ip_address = true`.
  - Verified SSH access from WSL using `~/.ssh/bolaji-ec2` (`chmod 600`) as `ubuntu` onto the instance in `10.0.1.0/24`.
- **Key Takeaways:**
  - `vpc_security_group_ids` takes a list (`[...]`); repeated rule resources require unique local names.
  - Existing `~/.ssh/bolaji-ec2` key (without `.pem`) works directly with `ssh -i ~/.ssh/bolaji-ec2 ubuntu@<public_ip>`.
Tools: aws_instance, aws_vpc_group, aws_vpc_group_ingress, aws_vpc_group_egress, aws_security_group.

### Day 41 — The Automation (`user_data`)
- **Date:** 2026-12-13
- **Environment:** AWS (`us-east-1`), WSL, `tmux`, `vim`, Git (`bolaji-infra-lab`)
- **What Was Built & Verified:**
  - Destroyed previous `aws_instance.web_server` via `terraform destroy -target=aws_instance.web_server` while preserving network/security/state resources.
  - Wired `user_data = file("${path.module}/user_data.sh")` into `aws_instance.web_server` to automate Docker installation on first boot.
  - Caught and fixed a bug in `user_data.sh` where `apt-get update` was passed extra package arguments (`install -y ...`), aborting the script under `set -euxo pipefail`.
  - Recreated the EC2 instance via `terraform apply`, verified `cloud-init` completed cleanly, and confirmed Docker installed automatically on boot.
- **Key Takeaways:**
  - `set -euxo pipefail` fails fast on bad flags/commands—always inspect `/var/log/cloud-init-output.log` when `user_data` doesn't produce the expected result.
  - `cloud-init` user data runs on initial instance creation/boot, so fixing `user_data.sh` requires replacing the instance to test a clean first-boot run.
  Tools: userdata, terraform destroy -target=aws_instance.web_server, ssh -i ~/.ssh/file ubuntu@public_ip.

Day 43 — Monday: The RDS Detachment (2026-12-15)Objective: Provision a private AWS RDS PostgreSQL instance (web-app-db / appdb) in the VPC accessible from EC2 over port 5432, but not publicly from the internet.   Infrastructure Built:Added second subnet (aws_subnet.public2) and aws_db_subnet_group.default (main-db-subnet-group).   Created RDS security group (aws_security_group.rds_sg) with ingress on port 5432 restricted to the EC2 security group, and set publicly_accessible = false on aws_db_instance.default (db.t3.micro, 20 GB gp3, encrypted, skip_final_snapshot = true).   Used manage_master_user_password = true so RDS manages credentials via AWS Secrets Manager.   Issues Hit & Fixes:FreeTierRestrictionError (backup retention): Adjusted backup_retention_period (0) to satisfy Free Tier limits.   FreeTierRestrictionError (instance size): Switched instance_class to a Free Tier-eligible size (db.t3.micro).   InvalidParameterCombination (Cannot find version 19 for postgres): Updated PostgreSQL engine_version to a supported GA version.   Bash !db: event not found on ARN: Single-quoted the Secrets Manager ARN to prevent Bash history expansion (!db).   Verification: Connected to appdb via psql from the EC2 instance (appdb=> prompt reached).

Tools: aws_db_instance, aws_security_group for the db, nc -zv -w 5 <RDS_ENDPOINT> Port, terraform state show resourcename.

Day 44:
Today I used terraform destroy to destroy all my resources, except my aws_s3_bucket resource. It was kinda tricky as terraform destroy can either be used on one or all. So initiailly in my bucket resource i gave it a lifecyle with prevent_delete as false, which wold prevent it from being deleted by then terraform refused to delete the rest as my new update was now holding it up. So i had to remove that, then used terraform state rm aws_s3_bucket.lab_bucket, and then terraform plan -destroy, terraform destroy anad finally terraform state import aws_s3_bucket.lab_bucket actualbucketname. That fixed it.
Tools: terraform plan -destroy, terraform state rm resource, terraform import resourcename bucketname.

Day 45:
I worked with Ansible today, I was to install it, and write a playbook that installs docker and copies application code to my EC2 instance, and I'm to confirm the installed application works, buuuut, my terraform code already installed docker on my instance using user_data, so i installed nginx, and created an index.html file to copy, and then confirmed Nginx was installed on my server and the files were copied into my server.
Tools: Ansilbe, ansible-inventory inventory.ini web -m ping, ansible-playbook inventory.ini playbook.yaml --syntax-check, ansible-playbook inventory.ini playbook.yaml.

## Day 46 — Automated Full-Stack Deployment (Ansible + Docker + Nginx)

**Date:** 2026-12-18  
**Environment:** AWS (`us-east-1`), Ubuntu 24.04 EC2 (`3.228.22.236`), Ansible, Docker Compose, Nginx  
**Status:** Complete (`ok=13 changed=11 unreachable=0 failed=0`)

### What Was Built
- Automated end-to-end server provisioning via a single Ansible playbook (`ansible/playbook.yaml`):
  - Installed Nginx and Docker packages (`docker-ce`, `docker-ce-cli`, `containerd.io`, `docker-compose-plugin`) without brittle version pins.
  - Created `/opt/bolaji-infra-lab`, synced the API build context, `.env` (`0600`), and Compose configuration.
  - Started the containerized app stack with `docker compose up -d` using `register` + `changed_when` for accurate change reporting.
  - Deployed the Nginx reverse proxy config from a Jinja2 template (`nginx_proxy.conf.j2`), enabled the `sites-enabled/bolaji-app` symlink, removed the default site, and wired a `Reload Nginx` handler (`state: reloaded`).
- Verified live HTTP routing through Nginx on port 80 returning `HTTP/1.1 200 OK` with `{"status":"success","visits":1}`.

### Key Issues Encountered & Fixes
1. **Inventory parse error & duplicate `notify:` key:** Fixed `inventory.ini` host group formatting and removed duplicate `notify:` mapping in `playbook.yaml`.
2. **APT dependency conflict (`containerd.io` vs. `docker.io`):** Dropped exact version pins and aligned Ansible with Docker's official repository packages (`docker-ce` + `docker-compose-plugin`) already configured on the AMI.
3. **Missing `.env` (`REDIS_PASSWORD` warning):** Added an explicit copy task for `../api/.env` (`mode: "0600"`) and synced the API build context before running `docker compose up -d`.
4. **Nginx startup failure & task ordering:** Caught a missing semicolon on `server_name` in `nginx_proxy.conf.j2`, fixed `Remove default Nginx site` to target `/etc/nginx/sites-enabled/default` (not the directory), moved template/symlink deployment ahead of starting `nginx`, and changed the handler from `started` to `reloaded`.

### Verification
```bash
ansible-playbook -i inventory.ini playbook.yaml
curl -i [http://3.228.22.236/](http://3.228.22.236/)
# HTTP/1.1 200 OK
# {"status":"success","visits":1}
