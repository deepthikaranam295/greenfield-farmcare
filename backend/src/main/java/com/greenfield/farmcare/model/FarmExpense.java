package com.greenfield.farmcare.model;
import lombok.*;
import org.springframework.data.annotation.*;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.*;
import java.time.Instant;
@Data @Builder @NoArgsConstructor @AllArgsConstructor
@Document(collection = "farmExpenses")
public class FarmExpense {
    @Id private String id;
    @Indexed private String farmId;
    private ExpenseCategory category;
    private Double amount;
    private String description, receiptUrl, vendorId, createdBy;
    private LocalDate expenseDate;
    @CreatedDate private Instant createdAt;
}
