-- Adding join from agenda person to agena telephone

select first_name, second_name, pt.id_telephone 
from agenda_person ap 
left join person_telephone pt on pt.id_person = ap.id_person 