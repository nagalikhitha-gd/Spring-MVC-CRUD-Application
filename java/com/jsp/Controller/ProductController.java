package com.jsp.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.jsp.Entity.Product;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;

@Controller
public class ProductController 
{
	@Autowired
	EntityManagerFactory emf;
	@RequestMapping("/ins")
	public String insert()
	{
		return "register";
	}
	
	
	@RequestMapping("/save")
	public String save(Product product)
	{
		EntityManager em=emf.createEntityManager();
		EntityTransaction et=em.getTransaction();
		et.begin();
		em.persist(product);
		et.commit();
		return "save";
	}
	@RequestMapping("/find")
	public String view(Model m)
	{
		EntityManager em=emf.createEntityManager();
		//fetching data from database
		List<Product> s=em.createQuery("from Product",Product.class).getResultList();
//		for(Product p:s)
//		{
//			System.out.println(p.getId());
//			System.out.println(p.getName());
//			System.out.println(p.getPrice());
//			System.out.println(p.getQuantity());
//		}
		//sending data from controller to view
		m.addAttribute("p",s);
		return "display";
	}
	@RequestMapping("/edit/{id}")
	public String edit(@PathVariable("id") int id,Model m)
	{
		EntityManager em=emf.createEntityManager();
		Product p=em.find(Product.class, id);
		m.addAttribute("product",p);
		return "edit";
	}
	
	@RequestMapping("/update")
	public String update(Product edited)
	{
		EntityManager em=emf.createEntityManager();
		EntityTransaction et=em.getTransaction();
		et.begin();
		Product existing=em.find(Product.class, edited.getId());
		existing.setName(edited.getName());
		existing.setPrice(edited.getPrice());
		existing.setQuantity(edited.getQuantity());
		et.commit();
		return "redirect:/find";
	}
	
	@RequestMapping("/delete/{id}")
	public String delete(@PathVariable("id") int id)
	{
		EntityManager em=emf.createEntityManager();
		EntityTransaction et=em.getTransaction();
		et.begin();
		Product p=em.find(Product.class,id);
		em.remove(p);
		et.commit();
		return "redirect:/find";
		
	}
	
	
	

}
