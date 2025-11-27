package com.nit.Userbean;

import java.sql.Date;

public class TransactionBean {
	private String sacc,racc,ttype,desc,status;
	private int amount;
	private Date date;
	public Date getDate() {
		return date;
	}
	public void setDate(Date date) {
		this.date = date;
	}
	public TransactionBean() {
		super();
	}
	public String getSacc() {
		return sacc;
	}
	public void setSacc(String sacc) {
		this.sacc = sacc;
	}
	public String getRacc() {
		return racc;
	}
	public void setRacc(String racc) {
		this.racc = racc;
	}
	public String getTtype() {
		return ttype;
	}
	public void setTtype(String ttype) {
		this.ttype = ttype;
	}
	public String getDesc() {
		return desc;
	}
	public void setDesc(String desc) {
		this.desc = desc;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public int getAmount() {
		return amount;
	}
	public void setAmount(int amount) {
		this.amount = amount;
	}
	

}
