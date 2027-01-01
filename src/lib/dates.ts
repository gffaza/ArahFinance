const JAKARTA = "Asia/Jakarta";

export function todayInJakarta(now = new Date()) {
  return new Intl.DateTimeFormat("en-CA", {
    timeZone: JAKARTA,
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  }).format(now);
}

export function currentMonthInJakarta(now = new Date()) {
  return todayInJakarta(now).slice(0, 7);
}

export function isMonthValue(value: string) {
  return /^\d{4}-(0[1-9]|1[0-2])$/.test(value);
}

export function monthRange(month: string) {
  if (!isMonthValue(month)) {
    throw new Error("Nilai bulan harus berformat YYYY-MM.");
  }

  const [yearText, monthText] = month.split("-");
  const year = Number(yearText);
  const monthIndex = Number(monthText);
  const lastDay = new Date(Date.UTC(year, monthIndex, 0)).getUTCDate();

  return {
    start: `${month}-01`,
    end: `${month}-${String(lastDay).padStart(2, "0")}`,
  };
}

export function shiftMonth(month: string, delta: number) {
  if (!isMonthValue(month)) {
    throw new Error("Nilai bulan harus berformat YYYY-MM.");
  }

  const [yearText, monthText] = month.split("-");
  const date = new Date(
    Date.UTC(Number(yearText), Number(monthText) - 1 + delta, 1),
  );
  const year = date.getUTCFullYear();
  const nextMonth = String(date.getUTCMonth() + 1).padStart(2, "0");
  return `${year}-${nextMonth}`;
}

export function jakartaHourMinute(now = new Date()) {
  const parts = new Intl.DateTimeFormat("en-GB", {
    timeZone: JAKARTA,
    hour: "2-digit",
    minute: "2-digit",
    hourCycle: "h23",
  }).formatToParts(now);

  const hour = Number(parts.find((part) => part.type === "hour")?.value ?? "0");
  const minute = Number(
    parts.find((part) => part.type === "minute")?.value ?? "0",
  );

  return { hour, minute };
}

export function briefingSlotInJakarta(now = new Date()) {
  const { hour, minute } = jakartaHourMinute(now);
  const minutes = hour * 60 + minute;

  if (minutes >= 16 * 60 + 30) {
    return "sore" as const;
  }

  if (minutes >= 7 * 60) {
    return "pagi" as const;
  }

  return null;
}

export function weekStartMondayInJakarta(now = new Date()) {
  const today = todayInJakarta(now);
  const utcNoon = new Date(`${today}T12:00:00Z`);
  const weekday = utcNoon.getUTCDay();
  const daysFromMonday = weekday === 0 ? 6 : weekday - 1;
  utcNoon.setUTCDate(utcNoon.getUTCDate() - daysFromMonday);
  return utcNoon.toISOString().slice(0, 10);
}

export function formatMonthLabel(month: string) {
  if (!isMonthValue(month)) {
    throw new Error("Nilai bulan harus berformat YYYY-MM.");
  }

  const [yearText, monthText] = month.split("-");
  const date = new Date(Date.UTC(Number(yearText), Number(monthText) - 1, 1));

  return new Intl.DateTimeFormat("id-ID", {
    month: "long",
    year: "numeric",
    timeZone: "UTC",
  }).format(date);
}
