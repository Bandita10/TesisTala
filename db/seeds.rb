# db/seeds.rb

puts "== Limpiando datos existentes =="
User.destroy_all
Client.destroy_all

puts "== Creando usuarios de Customer Care =="
User.create!([
  {
    email: 'soporte@talamobile.com',
    password: 'angel-banda-2026',
    password_confirmation: 'angel-banda-2026'
  },
  {
    email: 'angel@tala.com',
    password: 'password123',
    password_confirmation: 'password123'
  }
])

puts "== Creando préstamos de prueba para presentación =="
Client.create!([
  # --- Historial de Préstamos para CLI-001 (Todos Cerrados) ---
  {
    unique_id: "CLI-001",
    name: "Juan Carlos Pérez Gómez",
    curp: "PEGJ900101HDFRRN01",
    loan_id: "LOAN-1001",
    loan_status: "cerrado",
    payment_date: Date.parse("2026-03-10"),
    last_payment_amount: 1500.00,
    country: "MX"
  },
  {
    unique_id: "CLI-001",
    name: "Juan Carlos Pérez Gómez",
    curp: "PEGJ900101HDFRRN01",
    loan_id: "LOAN-1004",
    loan_status: "cerrado",
    payment_date: Date.parse("2026-05-22"),
    last_payment_amount: 3200.00,
    country: "MX"
  },
  {
    unique_id: "CLI-001",
    name: "Juan Carlos Pérez Gómez",
    curp: "PEGJ900101HDFRRN01",
    loan_id: "LOAN-1007",
    loan_status: "cerrado",
    payment_date: Date.parse("2026-07-15"),
    last_payment_amount: 2500.00,
    country: "MX"
  },
  {
    unique_id: "CLI-001",
    name: "Juan Carlos Pérez Gómez",
    curp: "PEGJ900101HDFRRN01",
    loan_id: "LOAN-1010",
    loan_status: "cerrado",
    payment_date: Date.parse("2026-08-05"),
    last_payment_amount: 4800.00,
    country: "MX"
  },

  # --- Cliente Adicional (Ejemplo Secundario Cerrado) ---
  {
    unique_id: "CLI-002",
    name: "María Elena López Hernández",
    curp: "LOHM880512MDFRRN03",
    loan_id: "LOAN-1002",
    loan_status: "cerrado",
    payment_date: Date.parse("2026-08-01"),
    last_payment_amount: 5000.00,
    country: "MX"
  },
  {
    unique_id: "CLI-002",
    name: "María Elena López Hernández",
    curp: "LOHM880512MDFRRN03",
    loan_id: "LOAN-1005",
    loan_status: "cerrado",
    payment_date: Date.parse("2026-08-12"),
    last_payment_amount: 1850.50,
    country: "MX"
  },
  {
    unique_id: "CLI-003",
    name: "Roberto Carlos Sánchez Cruz",
    curp: "SACR950320HDFRRN05",
    loan_id: "LOAN-1003",
    loan_status: "abierto",
    payment_date: Date.parse("2026-08-10"),
    last_payment_amount: 1200.00,
    country: "MX"
  }
])

puts "¡Datos de prueba insertados con éxito!"