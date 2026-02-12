package mvc.controller;
import java.util.ArrayList;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import mvc.dao.UserDao;
import mvc.entity.User;

@Controller
public class MvcController {

	@Autowired
	UserDao dao;

	@RequestMapping("/")
	public String MainLoad(ModelMap map) {
		List<User> users = dao.getAllUser();
		if (users.isEmpty()) {
			users = new ArrayList<>();
		}
		map.put("users", users);
		return "main";
	}

	@RequestMapping("/add")
	public String addUser() {
		return "add";
	}

	@RequestMapping("/save")
	public String save(User user, RedirectAttributes attributes) {
		dao.save(user);
		attributes.addFlashAttribute("message", "User Record added Succesfully");
		return "redirect:/";
	}
	
	@GetMapping("/delete/{id}")
	public String delete(@PathVariable("id") int id, RedirectAttributes attributes) {
		dao.deleteById(id);
		attributes.addFlashAttribute("message","User Record Deleted Succesfully");
		return "redirect:/";
	}
	
	@GetMapping("/edit/{id}")
	public String edit(@PathVariable("id") int id,ModelMap map) {
		map.put("user", dao.getById(id));
		return "/edit";
	}
	
	@GetMapping("/edit/update")
	public String update(User user, RedirectAttributes attributes) {
		dao.update(user);
		attributes.addFlashAttribute("message","User Record Updated Succesfully");
		return "redirect:/";
	}
}
