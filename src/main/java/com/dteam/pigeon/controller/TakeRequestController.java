package com.dteam.pigeon.controller;

import com.dteam.pigeon.data.api.TakeRequestRepository;
import com.dteam.pigeon.dto.TakeRequestDTO;
import com.dteam.pigeon.dto.converters.TakeRequestConverter;
import com.dteam.pigeon.model.TakeRequest;
import com.dteam.pigeon.service.TakeRequestService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.ws.rs.core.Response;
import java.util.List;

@RestController
@RequestMapping("takeRequest")
public class TakeRequestController {

    @Autowired
    private TakeRequestRepository takeRequestRepository;

    @Autowired
    private TakeRequestService takeRequestService;

    @PostMapping
    public TakeRequestDTO createRequest(@RequestBody(required = true) TakeRequestDTO dto) {
        TakeRequest request = TakeRequestConverter.fromDTO(dto);
        request = takeRequestService.createRequest(request);
        return TakeRequestConverter.toDTO(request);
    }

    @PostMapping("/confirm/{id}")
    public Response confirmRequest(@PathVariable("id") Long id) {
        takeRequestService.confirmRequest(id);
        return Response.ok().build();
    }

    @GetMapping
    public List<TakeRequest> findAll() {
        return takeRequestService.findForCurrentUser();
    }

    @GetMapping(path = "/{id}")
    public TakeRequest findByID(@PathVariable("id") Long id) {
        return takeRequestRepository.findById(id).orElseThrow();
    }

    @DeleteMapping(path = "/{id}")
    public void delete(@PathVariable("id") Long id) {
        takeRequestRepository.deleteById(id);
    }

}