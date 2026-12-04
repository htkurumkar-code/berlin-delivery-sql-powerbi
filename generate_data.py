import csv, random, datetime as dt
random.seed(42)
districts=["Mitte","Kreuzberg","Neukölln","Prenzlauer Berg","Charlottenburg","Friedrichshain","Schöneberg","Wedding","Lichtenberg","Steglitz"]
cuisines=["Pizza","Burger","Asian","Turkish","Indian","Italian","Healthy","Vegan"]
names=["Napoli","Burger Hub","Wok Express","Istanbul Grill","Taj Palace","Trattoria Roma","Green Bowl","Vegan Corner","Berlin Doner","Sushi Bar","Curry Haus","Pizza Express","Smash Burger","Noodle House","Bella Pasta"]
rest=[]
for i in range(1,41):
    rest.append((i,f"{random.choice(names)} {i}",random.choice(cuisines),random.choice(districts),"Restaurant"))
for j in range(41,47):
    rest.append((j,f"Lieferando Express {j-40}","Grocery",random.choice(districts),"Grocery"))
with open("restaurants.csv","w",newline="",encoding="utf-8") as f:
    w=csv.writer(f);w.writerow(["restaurant_id","restaurant_name","cuisine","district","category"]);w.writerows(rest)
start=dt.date(2026,9,1);days=91
rows=[];oid=1
hw=[1]*24
for h,wt in {11:3,12:6,13:6,14:3,15:2,16:2,17:4,18:9,19:10,20:8,21:5,22:2,23:1}.items(): hw[h]=wt
hw=[w if w!=1 else 0.3 for w in hw]
for d in range(days):
    day=start+dt.timedelta(days=d)
    n=random.randint(28,38)+(12 if day.weekday()>=4 else 0)+int(d/10)
    for _ in range(n):
        r=random.choice(rest)
        hour=random.choices(range(24),weights=hw)[0]
        minute=random.randint(0,59)
        grocery=r[4]=="Grocery"
        basket=round(random.gauss(32 if grocery else 24,8 if grocery else 7),2)
        basket=max(8,basket)
        promised=random.choice([30,35,40]) if not grocery else random.choice([20,25])
        base=promised-5+random.gauss(0,6)
        if hour in (18,19,20): base+=7
        if day.weekday()>=4: base+=3
        if r[3] in("Mitte","Kreuzberg") and hour in(18,19,20): base+=3
        mins=max(12,round(base))
        promo=1 if random.random()<0.22 else 0
        disc=round(basket*0.15,2) if promo else 0
        status="Cancelled" if random.random()<0.03 else "Delivered"
        rows.append((oid,day.isoformat(),hour,r[0],random.randint(1,60),random.randint(1,900),basket,promo,disc,promised,mins,status,random.choice([3,4,4,5,5,5]) if status=="Delivered" else ""))
        oid+=1
with open("orders.csv","w",newline="",encoding="utf-8") as f:
    w=csv.writer(f);w.writerow(["order_id","order_date","order_hour","restaurant_id","courier_id","customer_id","basket_value","promo_used","discount_amount","promised_minutes","delivery_minutes","status","rating"]);w.writerows(rows)
print(len(rows))
