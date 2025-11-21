---- display all customer details who have made more than 5 payments.
use sakila;
select * from customer
where customer_id in (
					select customer_id
                    from payment
                    group by customer_id 
                    having count(payment_id)>5               
					);                            
                    

2. Find the names of actors who have acted in more than 10 films.
select * from actor
where actor_id in (select actor_id
                   from film_actor                                             
                   group by actor_id
                   having count(*) > 10
                   );
                                                      
								
3. Find the names of customers who never made a payment.
select * from customer
where customer_id not in (select distinct customer_id from payment)


4. List all films whose rental rate is higher than the average rental rate of all films.


select * from film
where rental_rate > (select avg(rental_rate) from film);

5. List the titles of films that were never rented.
 
 SELECT title
FROM film
WHERE film_id NOT IN (
    SELECT DISTINCT inventory.film_id
    FROM rental
    JOIN inventory ON rental.inventory_id = inventory.inventory_id
);
6. Display the customers who rented films in the same month as customer with ID 5.
select * from customer

7. Find all staff members who handled a payment greater than the average payment amount.
select staff_id,first_name,last_name from staff
where staff_id in(select staff_id
                   from payment
                   where amount > (select avg(amount) from payment)
                   );
                   
                   
8. Show the title and rental duration of films whose rental duration is greater than the average.

select title,rental_duration from film
where rental_duration > (select avg(rental_duration) from film);

9. Find all customers who have the same address as customer with ID 1.

select customer_id ,first_name,last_name,address_id
from customer
where address_id = ( select address_id
					    from customer
                        where customer_id = 1);
                        
10. List all payments that are greater than the average of all payments.           

 select avg(amount) from payment
select amount from payment
where amount> (select avg(amount) from payment);