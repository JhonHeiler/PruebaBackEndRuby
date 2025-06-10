Task.destroy_all
User.destroy_all

u1 = User.create!(email: 'ana@ejemplo.com', full_name: 'Ana Pérez', role: 'admin')
u2 = User.create!(email: 'juan@ejemplo.com', full_name: 'Juan López', role: 'user')

Task.create!([
  { title: 'Comprar leche', description: 'Leche entera', status: 'pending', due_date: 2.days.from_now, user: u2 },
  { title: 'Pagar facturas', description: 'Electricidad y agua', status: 'done', due_date: 1.day.ago, user: u1 },
])
