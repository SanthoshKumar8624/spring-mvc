package mvc.dao;
import java.util.List;
import org.springframework.stereotype.Component;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import mvc.entity.User;
@Component
public class UserDao {
	EntityManagerFactory factory = Persistence.createEntityManagerFactory("dev");
	EntityManager manager = factory.createEntityManager();
	EntityTransaction transaction = manager.getTransaction();
	
	public void save(User user)
    {
		transaction.begin();
		manager.persist(user);
		transaction.commit();
	}
	@SuppressWarnings("unchecked")
	public List<User> getAllUser()
    {
		return manager.createNativeQuery("select * from user",User.class).getResultList();
	}
	public void deleteById(int id) {
		transaction.begin();
		manager.remove(manager.find(User.class, id));
		transaction.commit();
	}
	public User getById(int id)
    {
		return manager.find(User.class, id);
	}
	public void update(User user)
    {
		transaction.begin();
		manager.merge(user);
		transaction.commit();
	}
}
