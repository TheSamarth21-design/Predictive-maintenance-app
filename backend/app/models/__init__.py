"""ORM model package — import all models so Base.metadata sees them."""

from app.models.vendor import Vendor  # noqa: F401
from app.models.machine import Machine  # noqa: F401
from app.models.document import Document  # noqa: F401
from app.models.maintenance import MaintenanceRecord  # noqa: F401
from app.models.spare_part import SparePart  # noqa: F401
