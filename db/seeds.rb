# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb

# Créer des médecins
doctor1 = Doctor.create(first_name: "John", last_name: "Doe", specialization: "Cardiology")
doctor2 = Doctor.create(first_name: "Alice", last_name: "Brown", specialization: "Neurology")

# Créer des patients
patient1 = Patient.create(first_name: "Jane", last_name: "Smith", date_of_birth: "1990-05-10")
patient2 = Patient.create(first_name: "Bob", last_name: "Johnson", date_of_birth: "1985-08-15")

# Créer des rendez-vous
Appointment.create(doctor: doctor1, patient: patient1, date: "2025-04-05 10:00:00", reason: "Routine Check")
Appointment.create(doctor: doctor1, patient: patient2, date: "2025-04-06 11:00:00", reason: "Follow-up Visit")
Appointment.create(doctor: doctor2, patient: patient1, date: "2025-04-07 09:30:00", reason: "Neurological Exam")

puts "Database seeded!"