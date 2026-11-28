import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

class Gigasecond {

    private final LocalDateTime birthday;

    Gigasecond(LocalDate birthDate) {
        birthday = LocalDateTime.of(birthDate, LocalTime.of(0, 0));
    }

    Gigasecond(LocalDateTime birthDateTime) {
        birthday = birthDateTime;
    }

    LocalDateTime getDate() {
        return birthday.plusSeconds(1_000_000_000);
    }

}