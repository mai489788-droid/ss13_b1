-- phần A
-- Viết câu lệnh UPDATE để tái hiện lỗi dời lịch.
update Appointments
set appointment_date = '2025-01-10 08:00:00'
where appointment_id = 104;

-- Phần B
-- Viết mã lệnh SQL để xóa (DROP) trigger PreventPastAppointments cũ
drop trigger PreventPastAppointments;
-- Viết lại mã lệnh tạo mới (CREATE) trigger PreventPastAppointments đúng logic.
delimiter //

create trigger PreventPastAppointments
before update
on Appointments
for each row
begin

	if NEW.appointment_date < now() then
		signal sqlstate '45000'
        set message_text = 'Khong duoc dat lich trong qua khu';
	end if;

end //

delimiter ;