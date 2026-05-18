use rikkeiclinicdb;

/*
dữ liệu đầu vào:
- p_total_cost: tổng chi phí khám chữa bệnh
- p_patient_type: diện bệnh nhân

dữ liệu đầu ra:
- p_final_amount: số tiền cuối cùng phải thu
- p_message: thông báo trạng thái

loại tham số:
- in: dùng để nhận dữ liệu từ thu ngân
- out: dùng để trả kết quả tính toán ra ngoài
*/

delimiter //

create procedure calculatepayment(
    in p_total_cost decimal(18,2),
    in p_patient_type varchar(20),
    out p_final_amount decimal(18,2),
    out p_message varchar(100)
)
begin

    /*
    kiểm tra chi phí âm
    */

    if p_total_cost < 0 then
        set p_final_amount = 0;
        set p_message = 'Loi: Chi phi khong hop le';

    else

        case p_patient_type
            when 'BHYT' then
                set p_final_amount = p_total_cost * 0.2;
            when 'VIP' then
                set p_final_amount = p_total_cost * 0.9;
            when 'THUONG' then
                set p_final_amount = p_total_cost;

            else
                set p_final_amount = 0;
                set p_message = 'Loi: Dien benh nhan khong hop le';

        end case;

        /*
        chỉ báo thành công khi dữ liệu hợp lệ
        */

        if p_patient_type in ('BHYT', 'VIP', 'THUONG') then
            set p_message = 'Da tinh toan xong';
        end if;

    end if;

end //
delimiter ;

call calculatepayment(1000000, 'BHYT', @final_amount, @message);
select @final_amount, @message;

call calculatepayment(1000000, 'VIP', @final_amount, @message);
select @final_amount, @message;

call calculatepayment(1000000, 'THUONG', @final_amount, @message);
select @final_amount, @message;

call calculatepayment(-500000, 'VIP', @final_amount, @message);
select @final_amount, @message;