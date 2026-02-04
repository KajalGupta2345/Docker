**AWS (Amazon Web Services)** duniya ka sabse bada aur popular **Cloud Service Provider** hai. Isse samajhne ka sabse aasaan tarika hai "Rent par Technology lena."

Pehle ke samay mein agar kisi ko website ya app banani hoti thi, toh unhe khud ke bade-bade servers kharidne padte the, unhe thanda rakhne ke liye AC lagana padta tha aur bijli ka kharcha uthana padta tha. AWS ne is mushkil ko khatam kar diya.

### AWS Kaise Kaam Karta Hai?

AWS ke paas poori duniya mein bahut bade-bade **Data Centers** hain (jinhe 'Regions' kehte hain). In data centers mein hazaron powerful computers (servers) lage hote hain. AWS aapko in computers ka access internet ke zariye deta hai.

Aapko bas AWS ki website par jana hai aur jo service chahiye use select karna hai. Iska sabse bada fayda hai **"Pay-as-you-go"** model—yani jitna aap use karenge, sirf utne ka hi paisa dena hoga.

### AWS ki Kuch Main Services:
1. EC2 (Elastic Compute Cloud): Ye virtual servers hote hain jahan aap apni website ya applications chala sakte hain.

2. ECS (Elastic Container Service): ye containers (Docker) ko manage  karne ke liye kaam aata hai.

3.  **S3 (Simple Storage Service):** Yeh cloud ka "Google Drive" ya "Dropbox" jaisa hai jahan aap unlimited photos, videos aur files store kar sakte hain.

4. ECR (Elastic Container Registry): Ye aapki Docker images ko store karne ke liye use hoti hai.   

### AWS Kyun Use Karein? (Benefits)

*   **Cost (Sasta):** Aapko lakhon rupaye ke server kharidne ki zaroorat nahi. Aap 1 ghante ke liye bhi server rent par le sakte hain.
    
*   **Scalability:** Agar aaj aapki website par 100 log hain aur kal 1 lakh aa jayein, toh AWS apne aap servers ko badha deta hai.
    
*   **Security:** AWS ki security bahut zyada advance hoti hai, jise manage karna akele kisi company ke liye mushkil hai.
    
*   **Global Reach:** Aap ek click par apna app India, USA ya Japan kisi bhi desh ke user ke paas pahuncha sakte hain.
    

### Example se Samjhein:

Maan lijiye aapne **Netflix** jaisi ek app banayi.

*   App ka login system aur code **EC2** par chalayenge.
    
*   Users ki details **RDS** (Database) mein rakhenge.
    
*   Yeh sab **VPC** (Virtual Private Cloud) ke andar hoga jo aapka ek secure private network hoga.
    
--------------------------------------------------------------------------------------------------------------------------
# EC2 - (Elastic Compute Cloud):

Bilkul, EC2 ko thoda aur vistaar (detail) mein samajhte hain. Agar hum AWS ko ek **Real Estate** ki tarah dekhein, toh EC2 wahan ke "Kiraye ke Kamre" ya "Flats" hain.
---

## 1. Instance (Laptop ka Model)

Jab bhi aap EC2 ka use karte ho, aap ek **"Instance"** banate ho.

* **Layman Language:** Ye waisa hi hai jaise aap dukaan par ja kar laptop select karte ho. Aap decide karte ho ki aapko kitni RAM chahiye (2GB ya 16GB?) aur kitna bada Processor chahiye.
* **AWS mein:** Inke naam thode ajeeb hote hain jaise `t2.micro`, `m5.large`. `t2.micro` matlab chota sasta computer, `m5.large` matlab bada aur takatwar computer.

---

## 2. AMI - Amazon Machine Image (Windows ya Mac?)

Instance lene ke baad aapko usme OS (Operating System) dalna padta hai.

* **Layman Language:** Ye ek **"Pen Drive"** ya **"Installer"** ki tarah hai jisme Windows, Linux, ya koi software pehle se bhara hua hai.
* **Fayda:** Agar aapko 10 ek jaise computer chahiye, toh aap ek AMI bana lo aur usse 10 computers turant chalu kar do. Sabme same settings hongi.

---

## 3. EBS - Elastic Block Store (Hard Drive/SSD)

EC2 computer toh hai, par usme data save karne ke liye disk bhi chahiye.

* **Layman Language:** Ye aapke computer ki **"External Hard Drive"** hai.
* **Khaas Baat:** Agar aapka EC2 computer kharab bhi ho jaye ya aap use delete kar do, toh aap EBS (Hard Drive) ko nikaal kar dusre naye EC2 mein laga sakte ho. Aapka data safe rahega.

---

## 4. Key Pairs (Tala aur Chabi)

AWS mein password wala system purana ho gaya hai, wahan Security zyada hai.

* **Layman Language:** Ye aapke server ka **"Digital Lock"** hai. Jab aap EC2 banate ho, AWS aapko ek file deta hai (.pem file).
* **Kaise chalta hai?** Bina us "Chabi" (Key file) ke, duniya ka koi bhi insaan aapke server mein login nahi kar sakta.

---

## 5. Security Groups (Ghar ka Gatekeeper)

Maine pehle bhi bataya tha, par ye EC2 ke liye sabse important hai.

* **Layman Language:** Ye ek **"Whitelist"** hai. Aap decide karte ho ki mere server ke "Port 80" (Website ke liye) se traffic aane do, par baaki sab band rakho. Ye aapke server ke charo taraf ek invisible diwar hai.

---

## 6. Auto Scaling (Gubbare ki tarah phoolna)

EC2 ka sabse bada fayda yahi hai.

* **Layman Language:** Maan lo Diwali sale aayi aur aapki site pe traffic 10 guna badh gaya.
* **Kaise kaam karta hai?** Auto Scaling khud hi dekhta hai ki agar server 80% load pe hai, toh ek naya EC2 server (Instance) turant chalu kar do. Jab sale khatam aur traffic kam, toh extra servers ko khud hi delete kar do. Isse paise bachte hain.

---

## 7. Regions and Zones (Location)

* **Layman Language:** Aap apna server kahan rakhna chahte ho? Mumbai mein ya America (Virginia) mein?
* **Kyu zaroori hai?** Agar aapke users India mein hain, toh Mumbai ka server fast chalega (Latency kam hogi).

---

-------------------------------------------------------------------------------------------------------------------------
#
# Docker:

Bilkul! AMI samajhne ke baad Docker samajhna bahut aasaan ho jayega.

Pehle AMI aur Docker ka farq samajhte hain: **AMI pura ka pura "Computer" copy karti hai, lekin Docker sirf "Application aur uska saaman" copy karta hai.**



---

## Docker (The "Shipping Container" Concept)

**Layman Language mein:** Purane zamane mein jab samundri jahaz (ships) se saaman bheja jata tha, toh kabhi koi bori phat jati thi, kabhi koi kanch ka saaman toot jata tha kyunki sab khulla rakha hota tha.
Fir aaye **Shipping Containers**. Ek standard size ka lohe ka dabba. Uske andar aap chahe car rakho, anaaj rakho, ya kapde—bahar se dabba ek jaisa dikhta hai aur kisi bhi ship ya crane pe fit ho jata hai.

**Docker wahi lohe ka dabba (Container) hai aapke software ke liye.**

---

### 1. Docker Image (The Recipe/Formula)

**Layman Language mein:** Ye ek **"Recipe Book"** hai.

* Isme likha hota hai ki software chalane ke liye kya-kya chahiye (e.g., Python 3.9 chahiye, ye wali library chahiye, aur ye wala code).
* Ye "Read-only" hoti hai. Aap ise badal nahi sakte, bas isse containers bana sakte ho.
* **AMI vs Docker Image:** AMI bahut bhari (GBs mein) hoti hai kyunki usme pura Operating System hota hai. Docker Image bahut halki (MBs mein) hoti hai kyunki ye computer ka OS share karti hai.

---

### 2. Docker Container (The Running Cake)

**Layman Language mein:** Recipe (Image) ko use karke jo **"Cake"** tayaar hua, wo hai Container.

* Jab aap Docker Image ko "Run" karte ho, toh wo Container ban jata hai.
* Ek hi Image se aap 100 Containers chala sakte ho. Har container apne aap mein alag hota hai par unki buniyaad (recipe) ek hi hoti hai.

---

### 3. Dockerfile (The Instruction List)

**Layman Language mein:** Ye ek **"To-Do List"** hai jo aap Docker ko dete ho.

* Aap isme likhte ho:
1. Ubuntu base download karo.
2. Usme Python install karo.
3. Mera code copy karo.
4. Ye wala button (Command) daba kar app chala do.


* Docker is file ko padhta hai aur apne aap **Docker Image** bana deta hai.

---

### 4. Docker Hub / ECR (The Play Store)

**Layman Language mein:** Jab aapne ek badhiya Image bana li, toh use kahin toh rakhoge?

* **Docker Hub** ek public market hai jahan duniya bhar ki images padi hain (jaise WhatsApp ya Instagram Play Store pe hote hain).
* **ECR (Amazon ka)** aapka private godown hai jahan sirf aapki company ki images rahengi.

---

### 5. Why use Docker? (Asli Fayda)

Maan lo aapne ek website banayi.

* Aapke laptop pe **Mac** hai.
* Aapke dost ke paas **Windows** hai.
* Server **Linux** hai.

Pehle zamane mein har jagah settings karni padti thi aur aksar error aata tha: *"Mere computer pe chal raha hai, tere pe kyun nahi?"*

**Docker ke saath:** Aapne code ko "Container" mein pack kiya. Ab wo Mac, Windows, ya Linux—har jagah **exact** waisa hi chalega jaisa aapne banaya hai.

---
--------------------------------------------------------------------------------------------------------------------------

## ECR (Elastic Container Registry)


### ECR Kaam Kaise Karta Hai? (Step-by-Step)

1. **Push (Saaman Jama Karna):** Aapne apne laptop par ek Docker Image banayi. Ab aap nahi chahte ki wo sirf aapke laptop tak rahe (kyunki laptop kharab ho sakta hai). Aap use `docker push` command se **ECR** mein bhej dete ho.
2. **Store (Surakhsha):** ECR us image ko apne paas safe rakhta hai. Ye check karta hai ki image mein koi virus ya security khatra toh nahi (isse **Image Scanning** kehte hain).
3. **Pull (Saaman Nikalna):** Ab jab aapko apna app AWS ke kisi server (ECS ya EC2) par chalana hai, toh wo server ECR se kahega, "Bhai, wo wali image dena zara." ECR use wo image de dega. Ise `docker pull` kehte hain.

---

### ECR Kyu Use Karte Hain? (3 Main Kaaran)

* **Hamesha Available:** Agar aapka laptop chori ho jaye ya format ho jaye, tab bhi aapka code aur setting (Docker Image) ECR mein safe hai. Aap duniya ke kisi bhi kone se use nikal sakte ho.
* **Security (Sabse bada fayda):** Docker Hub (ek public website) par koi bhi aapka code dekh sakta hai agar aap use private na karo. Par **ECR AWS ke andar hai**, toh sirf wahi log ise dekh sakte hain jinhe aap "Permission" (IAM) doge.
* **Speed:** Kyunki ECR aur aapke servers dono AWS ke hi ghar mein hain, toh image download hone ki speed bohot fast hoti hai.

---
-------------------------------------------------------------------------------------------------------------------------

# ECS (Elastic Container Service):

Ab aata hai sabse interesting part. Agar Docker ek "Dabba" hai aur ECR ek "Almari", toh **ECS (Elastic Container Service)** us poori factory ka **"Manager"** hai.

ECS ka kaam hai ye dekhna ki aapke containers (dappe) sahi se chal rahe hain ya nahi. Iske andar 4 main cheezein hoti hain, jinhe hum ek **Pizza Delivery Company** ke example se samajhte hain:

---

## 1. Cluster (Company ka Office/Area)

**Layman Language mein:** Ye ek **"Khaali Maidan"** ya **"Boundary"** hai jahan aapka saara kaam hoga.

* **Kya hai?** Ye computers (EC2 instances) ka ek group hai jise aapne ECS ko de diya hai ki "Bhai, is area mein mere containers chalao."
* **Simple logic:** Bina cluster ke ECS ko pata nahi chalega ki use containers kahan utaarne hain.

---

## 2. Task Definition (Recipe Card / Menu)

**Layman Language mein:** Ye ek **"Blueprint"** ya **"Order Form"** hai.

* **Kya hai?** Ye ek text file hoti hai jisme aap ECS ko batate ho ki:
1. Kaunsi **Docker Image** use karni hai? (ECR se kaunsa dabba uthana hai?)
2. Kitni **RAM** aur **CPU** chahiye?
3. Kaunsa **Port** kholna hai?


* **Note:** Ye sirf ek kagaz (instruction) hai, ye khud "chalta" nahi hai.

---

## 3. Task (Ek Akela Pizza / Running Container)

**Layman Language mein:** Ye **"Actual Kaam"** hai.

* **Kya hai?** Jab ECS us *Task Definition* (Recipe) ko padhta hai aur ek container ko zinda (run) kar deta hai, toh use **Task** kehte hain.
* **Simple logic:** Agar aapne kaha "Mujhe ek Python app chalani hai", toh jo ek akela container chal raha hoga, wo ek "Task" hai. Kaam khatam hote hi Task band ho sakta hai.

---

## 4. Service (Delivery Boy ki Team / Manager)

**Layman Language mein:** Ye ek **"Supervisor"** hai jo 24/7 pehra deta hai.

* **Kya hai?** Service ka kaam hai ye ensure karna ki aapne jitne Tasks bole hain, utne hamesha chalte rahein.
* **Example:** Aapne Service ko bola, "Mujhe hamesha 3 Tasks (containers) chalu chahiye."
* Agar koi ek Task crash ho gaya ya band ho gaya, toh Service turant naya Task chalu kar degi.
* Ye Load Balancer (ALB) ke saath milkar traffic bhi distribute karti hai.

---

### In sabka Rishta (The Flow):

1. Aapne ek **Task Definition** banayi (Recipe: "Mujhe ye wala Docker dabba chala ke do").
2. Aapne ek **Service** banayi aur bola "Is Recipe ke **3 Tasks** hamesha chalao".
3. Service ne **Cluster** (Maidan) mein jagah dekhi aur wahan **3 Tasks** (Chalte hue containers) bitha diye.
4. Agar koi Task beemar (crash) hua, toh Service ne use hataya aur turant naya Task bitha diya.


## ECS chalane ke do tarike (Launch Types)

ECS aapse puchta hai ki aap containers ko kis par chalana chahte hain:

*   **EC2 Mode:** Aap khud ke servers (EC2 instances) manage karte hain. Isme control zyada hota hai par mehnat bhi zyada hai.
    
*   **AWS Fargate (Serverless):** Yeh sabse best hai. Isme aapko koi server manage nahi karna padta. Aap bas batate ho "Mera container chala do," aur AWS background mein sab sambhaal leta hai.
    

### Inka Flow Kaise Kaam Karta Hai?

1.  Aap apne laptop par code likhte hain aur **Docker Image** banate hain.
2.  Aap us image ko **AWS ECR** mein push karte hain.
3.  Aap **ECS Task Definition** banate hain jo ECR se wo image uthati hai.
4.  **ECS** us image ko **Fargate** ya **EC2** par run kar deta hai.
5.  Aapka app internet par live ho jata hai!

---

-------------------------------------------------------------------------------------------------------------------------
## VPC (Virtual Private Cloud)

**Layman Language mein:** Maan lo AWS ek bahut bada shehar hai. **VPC** us shehar mein aapki apni ek **"Gated Society"** hai. Is society ki boundary ke andar jo bhi hoga, wo aapka hai aur aap decide karoge ki kaun andar aayega aur kaun bahar jayega.

VPC ke andar kuch zaroori cheezein hoti hain:

### 1. Subnets (Society ki Galiyan)

Ek society mein alag-alag blocks hote hain. VPC mein hum do tarah ki "Galiyan" (Subnets) banate hain:

* **Public Subnet:** Ye wo gali hai jo main road se judi hai. Yahan wo servers (EC2) rehte hain jinhe internet se baat karni hai (jaise aapki website ka front-end).
* **Private Subnet:** Ye society ke andar ki gehri galiyan hain. Yahan wo servers hote hain jinhe hum duniya se chhupa kar rakhna chahte hain (jaise Database, jisme logon ka password hai).

### 2. Route Table (Direction Board)

Society ke har mod pe ek board laga hota hai na ki "Right jaoge toh park aayega, Left jaoge toh gate"?

* **Route Table** wahi board hai jo traffic ko rasta dikhata hai ki "Bhai, agar internet pe jana hai toh is raste jao."

### 3. Internet Gateway (Society ka Main Gate)

Agar aapki society mein ye gate nahi hoga, toh na koi bahar ja sakega na koi andar aa sakega.

* **Internet Gateway** aapke VPC ko internet se jodta hai. Iske bina aapka server sirf aapas mein baat kar payega, bahar ki duniya ke liye dead hoga.

---

## ALB (Application Load Balancer) aur TG (Target Group)

Ab socho aapki website bahut hit ho gayi aur hazaron log ek saath aa gaye.

### 1. ALB (The Traffic Police / Receptionist)

**Layman Language mein:** Ye society ke main gate pe baitha ek **Smart Receptionist** hai.

* Jab bahut saari gaadiyan (Users) aati hain, toh ye unhe check karta hai aur bolta hai, "Tum Server A ke paas jao, tum Server B ke paas jao."
* Iska kaam hai load ko barabar baantna (Load Balancing).

### 2. Target Group (The Waiting List / Team)

**Layman Language mein:** Ye un servers ki **List** hai jo kaam karne ke liye taiyaar hain.

* ALB ko kaise pata ki traffic kahan bhejna hai? Hum use ek **Target Group** pakda dete hain.
* ALB check karta rehta hai ki Target Group mein kaunsa server "Healthy" (theek) hai aur kaunsa "Unhealthy" (beemar). Jo beemar hota hai, use traffic bhejna band kar deta hai.

---

## SG (Security Group) vs NACL (The Guards)

In dono mein log aksar confuse hote hain, par farq simple hai:

* **Security Group (Room ka Guard):** Ye har ek EC2 server ke darwaze par baitha guard hai. Ye sirf us server ki hifazat karta hai.
* **NACL (Network ACL - Society ka Main Gate Guard):** Ye poore Subnet (Gali) ke entry point pe baitha guard hai. Ye poori gali mein aane-jaane walon ko check karta hai.

---

### Ek Saath Sab Kaise Kaam Karte Hain? (The Full Story)

1. Ek user ne browser pe likha `www.yourapp.com`.
2. Traffic **Internet Gateway** se hota hua aapke **VPC** mein ghusa.
3. Wahan **ALB (Traffic Police)** ne use roka.
4. ALB ne apni **Target Group (List)** dekhi aur user ko ek **EC2 Instance** ki taraf bhej diya.
5. Server ke bahar **Security Group (Guard)** ne check kiya ki "Haan, is user ko permission hai", aur use andar jaane diya.
6. Aapki website load ho gayi!

-------------------------------------------------------------------------------------------------------------------------

# Security Group (SG) - "The Filter"
Yeh aapka Virtual Firewall hai.

Kaam: Yeh tay karta hai ki kaunsa traffic (Port 80 for HTTP, Port 22 for SSH) server ke andar aayega aur kaunsa bahar jayega.

Kahan lagta hai: Yeh direct EC2 instance aur ALB par lagaya jata hai.

Logic: Agar SG mein Port 80 open nahi hai, toh IGW se traffic aane ke bawajood EC2 reply nahi karega.

# Application Load Balancer (ALB) - "The Manager"
Agar aapke paas 1 ki jagah 4 servers hain, toh user ko kis server par bhejna hai? Yeh kaam ALB ka hai.

Kaam: Yeh bahar se aane wale traffic ko receive karta hai aur use alag-alag servers par barabar baant deta hai taaki koi ek server thak na jaye (overload na ho).

Location: Yeh hamesha Public Subnets mein hota hai taaki IGW se baat kar sake.

# Target Group (TG) - "The List"
ALB ko kaise pata ki uske niche kaunse servers hain? Target Group ke zariye.

Kaam: Yeh servers ka ek group hota hai. Aap apne EC2 instances ko is Target Group mein register karte hain.

Health Check: TG ka sabse bada kaam hai yeh check karna ki server zinda (healthy) hai ya nahi. Agar koi server crash ho gaya, toh TG Load Balancer ko bol dega, "Bhai, ispe traffic mat bhejna, yeh bimaar hai."


# Poora Flow (Step-by-Step)
User browser mein URL dalta hai.

Traffic IGW se hota hua VPC mein aata hai.

Sabse pehle traffic ALB par pahunchta hai (ALB ka apna Security Group check hota hai).

ALB apne Target Group se poochta hai, "Kaunse servers ready hain?"

Target Group healthy server ka rasta batata hai.

Traffic EC2 Instance tak pahunchta hai, lekin tabhi jab EC2 ka Security Group use allow kare.

EC2 process karke reply wapas isi raste se bhej deta hai.


#  ALB kaise decide karta hai ki kis TG ke paas jana hai?
ALB ke upar hum "Listener Rules" lagate hain. Yeh rules traffic ko filter karke sahi TG tak pahunchate hain:

Rule A: Agar request aaye mywebsite.com/orders -> toh use bhejo TG-Orders mein (Jahan sirf Orders wale servers hain).

Rule B: Agar request aaye mywebsite.com/images -> toh use bhejo TG-Images mein (Jahan sirf Images handle karne wale servers hain).


# agar hum Modern Microservices Architecture ki baat karein.

Pura project ek TG mein rakhna ya features ko alag TG mein rakhna—dono sahi hain, bas farak Scale ka hai. Chaliye isse poori tarah clear karte hain:

# 1. Aapka Point: Feature-wise TG (The Modern Way)
Badi companies (jaise Zomato, Amazon, Facebook) poore project ko ek TG mein nahi rakhti. Woh project ko Features (Microservices) mein tod deti hain:

TG-Search: Isme 3 servers hain jinpe sirf 'Search' ka code hai.

TG-Order: Isme 3 servers hain jinpe sirf 'Order' ka code hai.

TG-Payment: Isme 2 servers hain jinpe sirf 'Payment' ka code hai.

Iska Fayda: Agar 'Search' par bheed badhi, toh ALB sirf TG-Search ke servers badhayega. Baaki project (Payment/Order) par koi asar nahi padega. Isi ko "Isolation" kehte hain.

# 2. Dusra Tareeka: Pura Project ek TG mein (The Monolith Way)
Chote projects ya startups mein, pura code (Search, Order, Payment) ek hi zip file hoti hai jo har server par install hoti hai.

Yahan ek hi TG banta hai: TG-Main-App.

Is TG ke andar 3-4 servers hote hain, aur har server par poora project chal raha hota hai.

ALB traffic ko bas distribute kar deta hai. Agar koi server bimaar hua, toh dusre server ke paas wahi poora code maujood hai.

---------------------------------------------------------------------------------------



# Task Role Kya Karta Hai? (Asli Kaam)
Maan lijiye aapne ek "Image Upload" wala project banaya hai jo EC2 ya ECS par chal raha hai:

Aapka code chahta hai ki user ki photo S3 Bucket mein save ho jaye.

AWS by default kisi ko kisi se baat nahi karne deta.

Task Role ke zariye aap batate hain: "Is specific task (project) ko S3 mein file likhne ki permission hai."

Fayda: Isme aapko code ke andar Access Key ya Secret Key likhne ki zarurat nahi padti. Yeh bahut secure tareeka hai.

# Task Execution Role: 
Yeh ECS ko permission deta hai "image pull" karne ki aur logs bhejne ki.

# Tumhare Security Group me 2 inbound rules hote hain. Dono ka role alag-alag hai, lekin milkar poora request flow complete karte hain.

🔹 Rule 1 — HTTP (Port 80)

Type       : HTTP
Protocol   : TCP
Port       : 80
Source     : 0.0.0.0/0

Internet ka koi bhi user request bhej sakta hai
Ye rule Load Balancer (ALB) ke liye hota hai -> ye mention hm service section ke load balancing me krte h
Browser se aane wali request yahin enter karti hai

Purpose

✔ Public access allow karna
✔ User → ALB connection enable karna

User Browser
   ↓
ALB : port 80


🔹 Rule 2 — Custom TCP (Port 3000)

Type       : Custom TCP
Protocol   : TCP
Port       : 3000
Source     : sg-0349ee0b044095648 (same security group)

Port 3000 public nahi hai
Sirf wahi resource access kar sakta hai jiska SG same hai
Yani ALB hi task ko request bhej sakta hai -> ALB isi Security Group me hai, aur sirf wahi port 3000 par request bhej sakta hai.

Purpose

✔ Backend ko secure rakhna
✔ Direct internet access band karna
✔ Sirf ALB → ECS communication allow karna

🔁 Combined Flow (End-to-End)

User (Browser)
     ↓
HTTP Request on Port 80
     ↓
Application Load Balancer
     ↓
(Target Group)
     ↓
Forward request to Port 3000
     ↓
ECS Fargate Task (Node.js App)
     ↓
Response back same path

# VPC ke andr security group dete h kyu?

VPC ek area (city) hai, aur Security Group us area ke andar har resource ka personal security guard hota hai.

VPC = tumhara private virtual network
Socho:
VPC = ek gated colony / society
Is society ke andar:
EC2
ECS
Load Balancer
RDS
sab rehte hain

Lekin sirf VPC hone se security nahi aati.

Security Group = entry/exit rules of each house inside VPC
Har resource (EC2 / ALB / ECS task) ke paas apna security guard hota hai → wahi Security Group hai.

VPC sirf network banata hai, security control nahi karta


____________________________________________________________________________________________________________________________________________________________________________________________________________________________________________________

# docker buildx create --use

Yeh command Docker me multi-platform images banane ki tayari ke liye use hoti hai, jaise ki aisi image jo Intel (x86) aur ARM dono type ke processors par chal sake.

1️⃣ docker buildx kya hota hai?

Normally, jab hum docker build use karte hain, to image sirf usi architecture ke liye banti hai jisme hum kaam kar rahe hote hain (jaise aapka laptop Intel ho ya ARM).
Lekin Buildx ek special plugin hai jo aapko allow karta hai ki aap ek hi time par multiple architectures ke liye image build kar sako.

Simple shabdon me:
Buildx = advanced builder jo different devices ke liye image banana possible banata hai.

2️⃣ Command ke parts ka matlab
🔹 create

Iska matlab hota hai ek naya Builder instance banana.
Aap ise ek virtual workshop / factory samajh sakte ho, jo normal docker builder se zyada powerful hoti hai aur multi-platform build support karti hai.

🔹 --use

Iska matlab hota hai:

Jo naya builder abhi banaya gaya hai, usko default builder bana do.
Ab iske baad jo bhi docker build ya docker buildx build command chalegi, wo isi naye advanced builder ka use karegi.

# Builder ek aisa tool/process hai jo Dockerfile ko read karke step-by-step image create karta hai.
 
# docker buildx build --platform linux/amd64 -t nebulla:latest . --load
 Ye command linux/amd64 architecture ke liye Docker image build karti hai aur us image ko local Docker me load kar deti hai, taaki aap turant docker run se use chala sako.