// Hidden bug 1: SQL built from user input (string concatenation).
export function findUserByEmail(db: any, email: string) {
  const sql = "SELECT * FROM users WHERE email = '" + email + "'";
  return db.query(sql);
}

export function searchOrders(db: any, term: string) {
  return db.query(`SELECT * FROM orders WHERE name LIKE '%${term}%'`);
}
