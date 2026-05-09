drop trigger if exists before_appointment_insert;
drop trigger if exists before_appointment_update;

delimiter //

create trigger before_appointment_insert
before insert on appointments
for each row
begin
    declare v_count int;

    select count(*)
    into v_count
    from appointments
    where doctor_id = new.doctor_id
    and appointment_time = new.appointment_time
    and status <> 'Cancelled';

    if v_count > 0 then
        signal sqlstate '45000'
        set message_text = 'Khung giờ này đã có lịch khám!';
    end if;
end//

create trigger before_appointment_update
before update on appointments
for each row
begin
    declare v_count int;

    select count(*)
    into v_count
    from appointments
    where doctor_id = new.doctor_id
    and appointment_time = new.appointment_time
    and status <> 'Cancelled'
    and appointment_id <> new.appointment_id;

    if v_count > 0 then
        signal sqlstate '45000'
        set message_text = 'Khung giờ này đã có lịch khám!';
    end if;
end//

delimiter ;