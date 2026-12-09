package cantin.dao;

import cantin.model.Job;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class JobDAO {
    private static final String COLS = "id,position,description,requirements,salary,quantity,deadline,contact";

    private static Job map(ResultSet rs) throws SQLException {
        Job j = new Job();
        j.setId(rs.getInt("id"));
        j.setPosition(rs.getString("position"));
        j.setDescription(rs.getString("description"));
        j.setRequirements(rs.getString("requirements"));
        j.setSalary(rs.getLong("salary"));
        j.setQuantity(rs.getInt("quantity"));
        j.setDeadline(rs.getDate("deadline"));
        j.setContact(rs.getString("contact"));
        return j;
    }

    public List<Job> findAll() { return Jdbc.query("SELECT " + COLS + " FROM jobs ORDER BY id DESC", JobDAO::map); }

    public Job findById(int id) { return Jdbc.queryOne("SELECT " + COLS + " FROM jobs WHERE id=?", JobDAO::map, id); }

    public void insert(Job j) {
        Jdbc.insert("INSERT INTO jobs(position,description,requirements,salary,quantity,deadline,contact) VALUES (?,?,?,?,?,?,?)",
                j.getPosition(), j.getDescription(), j.getRequirements(), j.getSalary(), j.getQuantity(), j.getDeadline(), j.getContact());
    }

    public void update(Job j) {
        Jdbc.update("UPDATE jobs SET position=?,description=?,requirements=?,salary=?,quantity=?,deadline=?,contact=? WHERE id=?",
                j.getPosition(), j.getDescription(), j.getRequirements(), j.getSalary(), j.getQuantity(), j.getDeadline(), j.getContact(), j.getId());
    }

    public void delete(int id) { Jdbc.update("DELETE FROM jobs WHERE id=?", id); }
}
