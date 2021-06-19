package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.AddressDTO;
import com.dteam.pigeon.model.Address;

public class AddressConverter {

    public static AddressDTO toDTO(Address address) {

        if (address == null)
            return null;

        AddressDTO addressDTO = AddressDTO.builder()
                .address(address.getAddress())
                .place(address.getPlace() != null ? address.getPlace().getName() : null)
                .build();
        return addressDTO;
    }

    public static Address fromDTO(AddressDTO dto) {

        if (dto == null)
            return null;

        Address address = Address.builder()
                .address(dto.getAddress())
                .place(null).build();
        return address;
    }

}
