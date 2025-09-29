Invoice.delete_all
ServiceUsage.delete_all
Service.delete_all
Reservation.delete_all
Guest.delete_all
Room.delete_all

room1 = Room.create!(number: "101", room_type: 0, price: 50000, status: 0)
room2 = Room.create!(number: "102", room_type: 1, price: 75000, status: 0)
room3 = Room.create!(number: "201", room_type: 2, price: 120000, status: 0)

guest1 = Guest.create!(first_name: "Sofía", last_name: "Jara", email: "sofiaj@gmail.com", phone: "926052004", document_id: "21527113-7")
guest2 = Guest.create!(first_name: "Christian", last_name: "Montecinos", email: "chrism@gmail.com", phone: "922102004", document_id: "98765432-1")

reservation1 = Reservation.create!(code: "R00001", guest: guest1, room: room1, check_in: Date.today, check_out: Date.today + 3, status: 0, adults: 2, children: 1)
reservation2 = Reservation.create!(code: "R00002", guest: guest2, room: room2, check_in: Date.today + 1, check_out: Date.today + 4, status: 0, adults: 1, children: 0)

service1 = Service.create!(name: "Minibar", price: 5000, is_active: true)
service2 = Service.create!(name: "Laundry", price: 8000, is_active: true)
service3 = Service.create!(name: "Massage", price: 20000, is_active: true)

ServiceUsage.create!(reservation: reservation1, service: service1, quantity: 2, used_at: DateTime.now, note: "2 drinks")
ServiceUsage.create!(reservation: reservation1, service: service2, quantity: 1, used_at: DateTime.now, note: "Laundry service")

Invoice.create!(reservation: reservation1, nights_subtotal: 150000, services_subtotal: 13000, tax: 31000, total: 194000, issued_at: DateTime.now, status: "paid")
Invoice.create!(reservation: reservation2, nights_subtotal: 225000, services_subtotal: 0, tax: 42750, total: 267750, issued_at: DateTime.now, status: "pending")