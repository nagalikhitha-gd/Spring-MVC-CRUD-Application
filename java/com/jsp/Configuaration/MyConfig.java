package com.jsp.Configuaration;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.support.AbstractAnnotationConfigDispatcherServletInitializer;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

@Configuration
@ComponentScan(basePackages ="com.jsp" )
public class MyConfig
{
	@Bean
	public EntityManagerFactory entityManagerFactory()
	{
		return Persistence.createEntityManagerFactory("jsp");
	}
	@Bean
	public EntityManager entityManager()
	{
		return entityManagerFactory().createEntityManager();
	}
	@Bean
	InternalResourceViewResolver resolver()
	{
		InternalResourceViewResolver res=new InternalResourceViewResolver();
		res.setPrefix("/WEB-INF/");
		res.setSuffix(".jsp");
		return res;
	}
	
}

