# Task 1: int, float, str, bool + type()
followers = 1250
avg_rating = 4.6
favorite_app = "Spotify"
is_premium_user = True

print(followers, type(followers))
print(avg_rating, type(avg_rating))
print(favorite_app, type(favorite_app))
print(is_premium_user, type(is_premium_user))


#Task 2: Zomato order + 18% GST
price_str = input("Enter the Zomato order price: ")
price = float(price_str)
final_bill = price + price * 0.18
print(f"Final bill (with 18% GST): ₹",final_bill)


# Task 3: Flipkart cart total ----------
cart_prices = ['199.99', '299.50', '150']
total = 0.0
for p in cart_prices:
    total += float(p)
print(f"Total cart value: ₹{total:.2f}")


# Task 4: is_discount_applicable
def is_discount_applicable(order_amount):
    return order_amount > 500


print(is_discount_applicable(450.0))
print(is_discount_applicable(750.0))


#  Task 5: Spotify ratings
ratings = ['4.5', '3.0', '5', '4.2']
ratings_float = [float(r) for r in ratings]
print("Highest rating:", max(ratings_float))