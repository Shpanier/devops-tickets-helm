<!-- Written by instructor tooling from the same source as the chat's formula sheet. -->
# דף נוסחאות: חבילה אחת, שני אולמות

הערכים האישיים שלכם (מזהה הקופה וההופעה) בראש ההודעה הראשונה של הצ׳אט. מה שבסוגריים משולשים, כמו `<name>`, מחליפים בערך שלכם, בלי הסוגריים.

## 1. הטרמינל וה־Codespace

ה־Codespace הוא מחשב Linux בענן שנפתח בדפדפן: למעלה עורך קבצים, ולמטה טרמינל שבו מקלידים פקודות. בפרק הזה הפקודות הבסיסיות של הטרמינל, שמשמשות בכל השלבים.

| פקודה | מה היא עושה, והארגומנטים |
|---|---|
| ‏`Ctrl+C` | עוצר את מה שרץ בטרמינל הזה |
| ‏`↑`, ואז `Enter` | מריץ שוב את הפקודה הקודמת |
| ‏`+` בחלונית הטרמינל | טרמינל נוסף. באחד רצה פקודת המדידה, ובשני שאר הפקודות |
| הלשונית `PORTS` | הפורטים של ה־Codespace. סמל הגלובוס בשורה של 8080 פותח את האפליקציה בדפדפן |
| ‏`cd "$CODESPACE_VSCODE_FOLDER"` | חזרה לתיקייה הראשית של ה־repository. כל הפקודות רצות ממנה |
| ‏`curl -s localhost:<port>/<path>` | בקשה לאפליקציה מהטרמינל. הדגל `-s` בלי הודעות של curl. למשל `curl -s localhost:9000/health` |

## 2. האפליקציה

האפליקציה של התרגיל היא קופת כרטיסים קטנה ב־`Node.js`: היא מוכרת כרטיסים להופעה אחת, ורושמת כל כרטיס שנמכר במסד הנתונים שלה. בפרק הזה הגרסאות שלה, ההגדרות שלה במשתני סביבה, והכתובות שלה.

| פקודה | מה היא עושה, והארגומנטים |
|---|---|
| ‏`v1/`, ‏`v2/` | גרסה 1.0.0 וגרסה 2.1.0. ה־images שלהן: ‏`tickets:1` ו־`tickets:2.1` |
| משתני הסביבה של האפליקציה | ‏`OFFICE_ID` המזהה שלכם. ‏`STORE` איפה הכרטיסים נשמרים: ‏`sqlite` (קובץ בתוך ה־pod) או `postgres` (עם `DATABASE_URL`). ‏`SHUTDOWN_DELAY_MS` כמה מילישניות האפליקציה ממשיכה לענות אחרי SIGTERM, לפני שהיא יוצאת |
| ‏`/stats` | מה האפליקציה יודעת: ‏`sold`, ‏`version`, ‏`host` (ה־pod שענה), ‏`store`, ‏`id` |
| ‏`/health`, ‏`/ready` | ‏200 כל עוד ה־process עונה; ‏200 רק כשהאפליקציה פתוחה למכירה ומסד הנתונים שלה עונה |
| הדף של האפליקציה | בדפדפן, מהלשונית `PORTS`: ההופעה, קנייה של כרטיס, וה־pod שענה |

## 3. ‏Docker, ‏kind ו־kubectl

‏kind מקים cluster של Kubernetes בתוך ה־Docker של ה־Codespace, ו־`kubectl` מדבר איתו. בפרק הזה בונים images, מכניסים אותם ל־cluster, ומסתכלים על מה שרץ בו.

| פקודה | מה היא עושה, והארגומנטים |
|---|---|
| ‏`docker build -t <name>:<tag> -f <Dockerfile> <folder>` | בונה image. ‏`-t` השם והתג, ‏`-f` הקובץ, ‏`<folder>` התיקייה שנשלחת לבנייה. למשל `docker build -t web:0.1 -f Dockerfile.web site` |
| ‏`kind create cluster --name <name> --config <file> --wait <time>` | מקים cluster, ומחכה עד שהוא מוכן. למשל `kind create cluster --name lab --wait 1m` |
| ‏`kind load docker-image <image> <image> --name <cluster>` | מכניס images של Docker ל־cluster. בלי זה kind לא רואה אותם |
| ‏`kubectl apply -f <file>` | יוצר או משנה את מה שכתוב בקובץ |
| ‏`kubectl get pods`, ‏`kubectl get deploy,svc` | ה־pods, ה־Deployments וה־Services. ‏`-n <namespace>`: של namespace אחר. ‏`-A`: של כולם. ‏`-o wide`: עוד עמודות, למשל ה־image |
| ‏`kubectl describe pod <pod>`, ‏`kubectl logs <pod>` | הפרטים והאירועים של pod; מה שהוא הדפיס |
| ‏`kubectl rollout status <kind>/<name>` | מחכה עד שהחלפת גרסה נגמרת. ‏`rollout undo deployment/<name>`: חזרה לגרסה הקודמת של ה־Deployment |
| ‏`kubectl -n <namespace> port-forward svc/<name> <port>:<port>` | מעביר פורט של ה־Codespace לפורט של Service, עד Ctrl+C. למשל `kubectl port-forward svc/web 9000:80` |

## 4. ‏Helm

‏Helm אורז אפליקציה של Kubernetes כ־chart: קבצי YAML עם מקומות שמתמלאים מקבצי ערכים. בפרק הזה המבנה של chart, איך כותבים ביטוי בתבנית, והפקודות של Helm.

| פקודה | מה היא עושה, והארגומנטים |
|---|---|
| ‏`helm lint <chart> -f <values>` | בודק את ה־chart: שהתבניות נקראות, ושיוצא מהן YAML תקין. לא שולח כלום ל־cluster |
| ‏`helm template <release> <chart> -f <values>` | מדפיס את ה־YAML שה־chart מייצר עם הערכים האלה, בלי לשלוח אותו ל־cluster |
| ‏`helm upgrade --install <release> <chart> -f <values> --wait --timeout <time>` | מתקין release, או משדרג אותו אם הוא כבר קיים. ‏`--wait` מחכה שה־pods מוכנים, ולכל היותר `--timeout`. למשל `helm upgrade --install web charts/web -f charts/web/values-dev.yaml --wait --timeout 1m` |
| ‏`--set <key>=<value>` | משנה ערך אחד, רק בפקודה הזו, מעל קבצי הערכים. למשל `--set web.port=9000` |
| ‏`-n <namespace> --create-namespace` | ‏release ב־namespace אחר, שנוצר אם הוא לא קיים |
| ‏`helm list`, ‏`helm list -A` | ה־releases של ה־namespace הזה, או של כולם: ‏`REVISION`, ‏`STATUS` |
| ‏`helm history <release> --max <n>` | ה־revisions האחרונים: ‏`STATUS` (`deployed` רץ עכשיו, ‏`superseded` הוחלף, ‏`failed` נכשל), ו־`DESCRIPTION` מה קרה |
| ‏`helm rollback <release> <revision>` | ‏revision חדש, שהוא עותק של revision ישן |
| ‏`helm get values <release>` | הערכים שנתתם ל־revision האחרון: מהקבצים שאחרי `-f`, ומ־`--set` |
| ‏`helm uninstall <release>` | מוחק release, וכל מה שהוא יצר |

**המבנה של chart:**

```text
chart/<name>/
  Chart.yaml              # the chart's name and version
  values.yaml             # the defaults of every installation
  values-<venue>.yaml     # one per installation: only what differs
  templates/              # YAML, with {{ ... }} where a value goes
```

**ביטוי בתבנית:**

```yaml
port: {{ .Values.<key> }}                # the value of <key>, from the values files
host: {{ .Values.<key>.<key> }}          # a key inside a key: with a dot
```

## 5. פקודת המדידה: `./probe <name>`

זו הפקודה היחידה שהתרגיל מביא איתו: היא שולחת לאפליקציה עשרה קונים בשנייה, וסופרת מה קרה לכל אחד מהם. מריצים אותה בטרמינל נפרד בזמן כל ניסוי, ומדביקים בצ׳אט את שורת ה־`SUMMARY` שהיא מדפיסה כשעוצרים אותה.

| פקודה | מה היא עושה, והארגומנטים |
|---|---|
| ‏`./probe <name>` | עשרה קונים בשנייה, עד Ctrl+C, אל `localhost:8080`. השם כתוב בכל שלב |
| ‏`./probe <name> <port>` | אותו דבר, אל פורט אחר של ה־Codespace, למשל `./probe test 9000` |
| שורה בכל שנייה | סימן לכל קונה: ‏`●` קיבל כרטיס, ‏`✗` לא קיבל, ‏`◆` קיבל מספר שכבר נמכר. אחריהם כמה קיבלו מתוך כמה, למה האחרים לא (`refused` אף אחד לא מאזין, ‏`reset` החיבור נחתך, ‏`timeout` אין תשובה תוך שנייה, ‏`HTTP503` האפליקציה עמוסה, עולה או נסגרת), הגרסה שמכרה, ומי ענה: ה־pod, או כמה pods |
| שורה שמתחילה ב־`──` | משהו השתנה: האפליקציה הפסיקה למכור (ולמה), מוכרת שוב, גרסה חדשה (`version 1.0.0 → 2.1.0`), או pod חדש שעונה |
| ‏`SUMMARY` | שורה אחת כשעוצרים, מתחת ל־`paste this line in the chat`: ‏`sent` נשלחו, ‏`sold` קיבלו, ‏`fail` לא קיבלו, ‏`dup` מספרים שנמכרו פעמיים, ‏`lost` כרטיסים שנמכרו והאפליקציה כבר לא מכירה, ‏`outage` ההפסקה הארוכה, ‏`versions` הגרסאות שמכרו, ‏`hosts` כמה pods מכרו |
